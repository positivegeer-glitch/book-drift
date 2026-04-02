
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.common.BizException;
import com.fuzzes.bookshare.common.ErrorCode;
import com.fuzzes.bookshare.mapper.BookMapper;
import com.fuzzes.bookshare.mapper.OrderMapper;
import com.fuzzes.bookshare.mapper.UserMapper;
import com.fuzzes.bookshare.model.dto.BookApplyReq;
import com.fuzzes.bookshare.model.entity.Book;
import com.fuzzes.bookshare.model.entity.BookOrder;
import com.fuzzes.bookshare.model.entity.User;
import com.fuzzes.bookshare.model.vo.OrderVO;
import com.fuzzes.bookshare.model.vo.PassportItemVO;
import com.fuzzes.bookshare.security.UserContext;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Random;

@Service
@RequiredArgsConstructor
public class OrderService {

    private final OrderMapper orderMapper;
    private final BookMapper bookMapper;
    private final UserMapper userMapper;
    private final UserService userService;
    private final NotificationService notificationService;

    private final Random random = new Random();

    @Transactional
    public Long apply(BookApplyReq req) {
        User me = userService.current();

        if ("BANNED".equalsIgnoreCase(me.getStatus())) {
            throw BizException.of(ErrorCode.FORBIDDEN, "账号已被封禁，无法申请");
        }
        if (me.getCreditScore() != null && me.getCreditScore() < Consts.CREDIT_MIN_BORROW) {
            throw BizException.of(ErrorCode.FORBIDDEN, "信用分低于" + Consts.CREDIT_MIN_BORROW + "，请先进行信用修复答题");
        }

        Book b = bookMapper.findById(req.getBookId());
        if (b == null) throw BizException.of(ErrorCode.NOT_FOUND, "图书不存在");
        if (b.getOnShelf() == null || b.getOnShelf() == 0 || "OFF_SHELF".equalsIgnoreCase(b.getStatus())) {
            throw BizException.of(ErrorCode.CONFLICT, "图书已下架，无法申请");
        }
        if (!"IDLE".equalsIgnoreCase(b.getStatus())) {
            throw BizException.of(ErrorCode.CONFLICT, "图书当前不可申请（可能已被申请/借阅中）");
        }
        if (me.getId().equals(b.getHolderId())) {
            throw BizException.of(ErrorCode.CONFLICT, "不能申请自己的书");
        }

        // 防止重复申请（同一用户同一本书）
        if (orderMapper.countActiveByBookAndUser(b.getId(), me.getId()) > 0) {
            throw BizException.of(ErrorCode.CONFLICT, "你已申请过该书，请勿重复申请");
        }
        // 本项目设计：一本书同一时间只允许一个申请单（防止多方抢占导致流程复杂）
        if (orderMapper.countActiveByBook(b.getId()) > 0) {
            throw BizException.of(ErrorCode.CONFLICT, "该书已有进行中的申请/订单，请稍后再试");
        }

        String mode = b.getMode();
        Integer borrowDays = null;
        if ("CIRCULATE".equalsIgnoreCase(mode)) {
            if (req.getBorrowDays() == null) {
                throw BizException.of(ErrorCode.PARAM_ERROR, "循环借阅模式必须填写 borrowDays");
            }
            borrowDays = req.getBorrowDays();
        }

        BookOrder o = new BookOrder();
        o.setBookId(b.getId());
        o.setMode(mode);
        o.setStatus("APPLYING");
        o.setFromUserId(b.getHolderId()); // 当前持书人审批
        o.setToUserId(me.getId());
        o.setBorrowDays(borrowDays);
        o.setPenaltyDays(0);

        orderMapper.insert(o);

        // 锁定图书（进入申请中）
        bookMapper.updateStatus(b.getId(), "APPLYING");

        // 通知：持书人收到申请提醒
        notificationService.send(b.getHolderId(),
                "APPLY",
                "新的" + ("CIRCULATE".equalsIgnoreCase(mode) ? "借阅" : "漂流") + "申请",
                "用户【" + me.getNickname() + "】申请《" + b.getTitle() + "》",
                o.getId(), b.getId());

        // 通知：申请人
        notificationService.send(me.getId(),
                "APPLY",
                "申请已提交",
                "你已申请《" + b.getTitle() + "》，请等待持书人审批",
                o.getId(), b.getId());

        return o.getId();
    }

    @Transactional
    public void approve(Long orderId) {
        User me = userService.current();
        BookOrder o = orderMapper.findById(orderId);
        if (o == null) throw BizException.of(ErrorCode.NOT_FOUND, "订单不存在");
        if (!"APPLYING".equalsIgnoreCase(o.getStatus())) {
            throw BizException.of(ErrorCode.CONFLICT, "当前订单状态不可审批");
        }
        if (!me.getId().equals(o.getFromUserId())) {
            throw BizException.of(ErrorCode.FORBIDDEN, "只有当前持书人可以审批");
        }

        Book b = bookMapper.findById(o.getBookId());
        if (b == null) throw BizException.of(ErrorCode.NOT_FOUND, "图书不存在");

        String pickupCode = genPickupCode();
        orderMapper.approve(orderId, "WAIT_PICKUP", LocalDateTime.now(), pickupCode);

        // 通知申请人：审批通过 + 取书码
        notificationService.send(o.getToUserId(),
                "APPROVED",
                "审批通过，等待线下取书",
                "你申请的《" + b.getTitle() + "》已通过审批，取书码：" + pickupCode + "（交接时出示给持书人核销）",
                orderId, b.getId());
    }

    @Transactional
    public void reject(Long orderId, String remark) {
        User me = userService.current();
        BookOrder o = orderMapper.findById(orderId);
        if (o == null) throw BizException.of(ErrorCode.NOT_FOUND, "订单不存在");
        if (!"APPLYING".equalsIgnoreCase(o.getStatus())) {
            throw BizException.of(ErrorCode.CONFLICT, "当前订单状态不可拒绝");
        }
        if (!me.getId().equals(o.getFromUserId())) {
            throw BizException.of(ErrorCode.FORBIDDEN, "只有当前持书人可以审批");
        }

        Book b = bookMapper.findById(o.getBookId());
        orderMapper.updateStatus(orderId, "REJECTED", remark == null ? "持书人拒绝" : remark);

        // 释放图书
        if (b != null) {
            bookMapper.updateStatus(b.getId(), "IDLE");
        }

        notificationService.send(o.getToUserId(),
                "REJECTED",
                "申请被拒绝",
                "你申请的《" + (b == null ? "" : b.getTitle()) + "》被持书人拒绝：" + (remark == null ? "无" : remark),
                orderId, b == null ? null : b.getId());
    }

    @Transactional
    public void verifyPickup(Long orderId, String code) {
        User me = userService.current();
        BookOrder o = orderMapper.findById(orderId);
        if (o == null) throw BizException.of(ErrorCode.NOT_FOUND, "订单不存在");
        if (!"WAIT_PICKUP".equalsIgnoreCase(o.getStatus())) {
            throw BizException.of(ErrorCode.CONFLICT, "当前订单状态不可核销取书码");
        }
        if (!me.getId().equals(o.getFromUserId())) {
            throw BizException.of(ErrorCode.FORBIDDEN, "只有持书人可以核销取书码");
        }
        if (o.getPickupCode() == null || !o.getPickupCode().equals(code)) {
            throw BizException.of(ErrorCode.PARAM_ERROR, "取书码不正确");
        }

        Book b = bookMapper.findById(o.getBookId());
        if (b == null) throw BizException.of(ErrorCode.NOT_FOUND, "图书不存在");

        LocalDateTime pickupTime = LocalDateTime.now();
        LocalDateTime due;
        if ("CIRCULATE".equalsIgnoreCase(o.getMode())) {
            due = pickupTime.plusDays(o.getBorrowDays() == null ? 0 : o.getBorrowDays());
        } else {
            due = pickupTime.plusDays(Consts.DRIFT_DAYS);
        }

        orderMapper.pickupSuccess(orderId, "IN_PROGRESS", pickupTime, due);

        // 更新图书：持书人变更为申请人，状态借阅中
        bookMapper.updateHolder(b.getId(), o.getToUserId());
        bookMapper.updateStatus(b.getId(), "IN_PROGRESS");

        // 通知双方：交接成功
        notificationService.send(o.getToUserId(),
                "PICKUP_SUCCESS",
                "线下交接成功",
                "你已成功取到《" + b.getTitle() + "》，请按规则使用并在到期前完成归还/传递。",
                orderId, b.getId());

        notificationService.send(o.getFromUserId(),
                "PICKUP_SUCCESS",
                "线下交接成功",
                "你已将《" + b.getTitle() + "》交接给对方，系统开始计时。",
                orderId, b.getId());
    }

    @Transactional
    public void applyReturn(Long orderId) {
        User me = userService.current();
        BookOrder o = orderMapper.findById(orderId);
        if (o == null) throw BizException.of(ErrorCode.NOT_FOUND, "订单不存在");
        if (!"CIRCULATE".equalsIgnoreCase(o.getMode())) {
            throw BizException.of(ErrorCode.CONFLICT, "只有循环借阅订单才需要归还");
        }
        if (!"IN_PROGRESS".equalsIgnoreCase(o.getStatus())) {
            throw BizException.of(ErrorCode.CONFLICT, "当前订单状态不可发起归还");
        }
        if (!me.getId().equals(o.getToUserId())) {
            throw BizException.of(ErrorCode.FORBIDDEN, "只有借阅者可以发起归还");
        }

        Book b = bookMapper.findById(o.getBookId());
        String returnCode = genReturnCode();
        orderMapper.applyReturn(orderId, "WAIT_RETURN", LocalDateTime.now(), returnCode);

        notificationService.send(o.getFromUserId(),
                "RETURN_APPLY",
                "借阅者发起归还",
                "《" + (b == null ? "" : b.getTitle()) + "》归还码：" + returnCode + "（线下归还后由你核销）",
                orderId, b == null ? null : b.getId());

        // 注意：归还码只发给原主（借出人）用于核销；借阅者不展示归还码，避免双方都能看到
        notificationService.send(o.getToUserId(),
                "RETURN_APPLY",
                "已发起归还",
                "你已发起《" + (b == null ? "" : b.getTitle()) + "》归还申请，系统已将归还码发送给原主，请线下归还后等待对方核销。",
                orderId, b == null ? null : b.getId());
    }

    @Transactional
    public void verifyReturn(Long orderId, String code) {
        User me = userService.current();
        BookOrder o = orderMapper.findById(orderId);
        if (o == null) throw BizException.of(ErrorCode.NOT_FOUND, "订单不存在");
        if (!"CIRCULATE".equalsIgnoreCase(o.getMode())) {
            throw BizException.of(ErrorCode.CONFLICT, "只有循环借阅订单才需要归还");
        }
        if (!"WAIT_RETURN".equalsIgnoreCase(o.getStatus())) {
            throw BizException.of(ErrorCode.CONFLICT, "当前订单状态不可核销归还码");
        }
        // 归还码由借阅者核销：原主线下验收后把归还码告知借阅者，借阅者输入归还码完成订单
        if (!me.getId().equals(o.getToUserId())) {
            throw BizException.of(ErrorCode.FORBIDDEN, "只有借阅者可以核销归还码(v3-check)");
        }

        if (o.getReturnCode() == null || !o.getReturnCode().equals(code)) {
            throw BizException.of(ErrorCode.PARAM_ERROR, "归还码不正确");
        }

        Book b = bookMapper.findById(o.getBookId());
        orderMapper.finish(orderId, "FINISHED", LocalDateTime.now());

        // 图书归还给原主
        if (b != null) {
            bookMapper.updateHolder(b.getId(), b.getOwnerId());
            // 如果图书处于下架状态，保持 OFF_SHELF，否则回到 IDLE
            String nextStatus = (b.getOnShelf() != null && b.getOnShelf() == 1) ? "IDLE" : "OFF_SHELF";
            bookMapper.updateStatus(b.getId(), nextStatus);
        }

        notificationService.send(o.getToUserId(),
                "RETURN_SUCCESS",
                "归还完成",
                "《" + (b == null ? "" : b.getTitle()) + "》归还流程已结束，感谢守约！",
                orderId, b == null ? null : b.getId());

        notificationService.send(o.getFromUserId(),
                "RETURN_SUCCESS",
                "归还完成",
                "你已核销归还码，订单结束。",
                orderId, b == null ? null : b.getId());
    }

    @Transactional
    public void finishDrift(Long orderId) {
        User me = userService.current();
        BookOrder o = orderMapper.findById(orderId);
        if (o == null) throw BizException.of(ErrorCode.NOT_FOUND, "订单不存在");
        if (!"DRIFT".equalsIgnoreCase(o.getMode())) {
            throw BizException.of(ErrorCode.CONFLICT, "只有爱心漂流订单才可以传递结束");
        }
        if (!"IN_PROGRESS".equalsIgnoreCase(o.getStatus())) {
            throw BizException.of(ErrorCode.CONFLICT, "当前订单状态不可传递结束");
        }
        if (!me.getId().equals(o.getToUserId())) {
            throw BizException.of(ErrorCode.FORBIDDEN, "只有当前持书人（读者）可以点击传递结束");
        }

        Book b = bookMapper.findById(o.getBookId());
        orderMapper.finish(orderId, "FINISHED", LocalDateTime.now());

        if (b != null) {
            // 漂流结束后，书仍由当前持书人持有，但状态回到闲置，等待下一次申请
            String nextStatus = (b.getOnShelf() != null && b.getOnShelf() == 1) ? "IDLE" : "OFF_SHELF";
            bookMapper.updateStatus(b.getId(), nextStatus);
        }

        notificationService.send(o.getToUserId(),
                "DRIFT_FINISH",
                "漂流阶段已结束",
                "你已完成《" + (b == null ? "" : b.getTitle()) + "》本轮漂流，可等待下一位申请人。",
                orderId, b == null ? null : b.getId());
    }

    @Transactional
    public void cancel(Long orderId, String remark) {
        User me = userService.current();
        BookOrder o = orderMapper.findById(orderId);
        if (o == null) throw BizException.of(ErrorCode.NOT_FOUND, "订单不存在");
        if (!( "APPLYING".equalsIgnoreCase(o.getStatus()) || "WAIT_PICKUP".equalsIgnoreCase(o.getStatus()) )) {
            throw BizException.of(ErrorCode.CONFLICT, "当前订单状态不可取消");
        }
        if (!me.getId().equals(o.getToUserId()) && !me.getId().equals(o.getFromUserId()) && !"ADMIN".equalsIgnoreCase(me.getRole())) {
            throw BizException.of(ErrorCode.FORBIDDEN, "只有申请人/持书人/管理员可以取消");
        }

        Book b = bookMapper.findById(o.getBookId());
        orderMapper.updateStatus(orderId, "CANCELED", remark == null ? "取消" : remark);

        if (b != null) {
            bookMapper.updateStatus(b.getId(), "IDLE");
        }

        notificationService.send(o.getToUserId(),
                "CANCELED",
                "订单已取消",
                "《" + (b == null ? "" : b.getTitle()) + "》订单已取消：" + (remark == null ? "" : remark),
                orderId, b == null ? null : b.getId());

        notificationService.send(o.getFromUserId(),
                "CANCELED",
                "订单已取消",
                "《" + (b == null ? "" : b.getTitle()) + "》订单已取消：" + (remark == null ? "" : remark),
                orderId, b == null ? null : b.getId());
    }

    public List<OrderVO> myOrders() {
        Long uid = UserContext.getUserId();
        List<OrderVO> list = orderMapper.listMyOrders(uid);

        // 权限控制：
        // 1) 取书码(pickupCode) 只允许借入人(申请人 toUser)查看
        // 2) 归还码(returnCode) 只允许借出人(原主/持书人 fromUser)查看
        // 说明：这样可以避免双方都看到同一验证码。
        for (OrderVO o : list) {
            if (o.getToUserId() == null || !uid.equals(o.getToUserId())) {
                o.setPickupCode(null);
            }
            if (o.getFromUserId() == null || !uid.equals(o.getFromUserId())) {
                o.setReturnCode(null);
            }
        }
        return list;
    }

    public List<PassportItemVO> passport(Long bookId) {
        return orderMapper.passport(bookId);
    }

    private String genPickupCode() {
        for (int i = 0; i < 20; i++) {
            String code = String.valueOf(100000 + random.nextInt(900000));
            if (orderMapper.existsPickupCode(code) == 0) return code;
        }
        throw BizException.of(ErrorCode.SERVER_ERROR, "生成取书码失败，请重试");
    }

    private String genReturnCode() {
        for (int i = 0; i < 20; i++) {
            String code = String.valueOf(100000 + random.nextInt(900000));
            if (orderMapper.existsReturnCode(code) == 0) return code;
        }
        throw BizException.of(ErrorCode.SERVER_ERROR, "生成归还码失败，请重试");
    }
}
