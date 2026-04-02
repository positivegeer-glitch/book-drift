
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.common.BizException;
import com.fuzzes.bookshare.common.ErrorCode;
import com.fuzzes.bookshare.mapper.BookMapper;
import com.fuzzes.bookshare.mapper.CommentMapper;
import com.fuzzes.bookshare.mapper.UserMapper;
import com.fuzzes.bookshare.model.dto.BookPublishReq;
import com.fuzzes.bookshare.model.entity.Book;
import com.fuzzes.bookshare.model.entity.User;
import com.fuzzes.bookshare.model.vo.BookDetailVO;
import com.fuzzes.bookshare.model.vo.BookVO;
import com.fuzzes.bookshare.security.UserContext;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.List;

@Service
@RequiredArgsConstructor
public class BookService {

    private final BookMapper bookMapper;
    private final UserMapper userMapper;
    private final CommentMapper commentMapper;
    private final UserService userService;
    private final NotificationService notificationService;

    public Long publish(BookPublishReq req) {
        User me = userService.current();

        // 简单枚举校验（防止乱传）
        if (!("CIRCULATE".equalsIgnoreCase(req.getMode()) || "DRIFT".equalsIgnoreCase(req.getMode()))) {
            throw BizException.of(ErrorCode.PARAM_ERROR, "mode 只能是 CIRCULATE 或 DRIFT");
        }
        if (!("NEW".equalsIgnoreCase(req.getConditionLevel())
                || "GOOD".equalsIgnoreCase(req.getConditionLevel())
                || "FAIR".equalsIgnoreCase(req.getConditionLevel())
                || "POOR".equalsIgnoreCase(req.getConditionLevel()))) {
            throw BizException.of(ErrorCode.PARAM_ERROR, "conditionLevel 只能是 NEW/GOOD/FAIR/POOR");
        }

        Book b = new Book();
        b.setTitle(req.getTitle());
        b.setAuthor(req.getAuthor());
        b.setIsbn(StringUtils.hasText(req.getIsbn()) ? req.getIsbn() : null);
        b.setDescription(req.getDescription());
        b.setCategoryId(req.getCategoryId());
        b.setConditionLevel(req.getConditionLevel().toUpperCase());
        b.setMode(req.getMode().toUpperCase());
        b.setCoverUrl(req.getCoverUrl());
        b.setOwnerId(me.getId());
        b.setHolderId(me.getId());
        b.setOwnerMessage(req.getOwnerMessage());
        b.setStatus("IDLE");
        b.setOnShelf(1);

        bookMapper.insert(b);

        // 信用分 +5（封顶100）
        int newScore = userService.addCredit(me.getId(), Consts.PUBLISH_BONUS);
        notificationService.send(me.getId(), "SYSTEM", "发布成功",
                "你发布了《" + b.getTitle() + "》，信用分 +" + Consts.PUBLISH_BONUS + "，当前信用分：" + newScore,
                null, b.getId());

        return b.getId();
    }

    public List<BookVO> listPublic(String keyword, Long categoryId, String mode) {
        if (mode != null && !"".equals(mode) && !("CIRCULATE".equalsIgnoreCase(mode) || "DRIFT".equalsIgnoreCase(mode))) {
            throw BizException.of(ErrorCode.PARAM_ERROR, "mode 只能是空 / CIRCULATE / DRIFT");
        }
        return bookMapper.listPublic(keyword, categoryId, mode == null ? null : mode.toUpperCase());
    }

    public BookDetailVO detail(Long bookId) {
        BookDetailVO vo = bookMapper.findDetail(bookId);
        if (vo == null) {
            throw BizException.of(ErrorCode.NOT_FOUND, "图书不存在");
        }

        // 评分统计
        vo.setAvgRating(commentMapper.avgRating(bookId));
        vo.setCommentCount(commentMapper.countByBook(bookId));

        // 联系方式：仅登录可见
        Long uid = UserContext.getUserId();
        if (uid != null) {
            User holder = userMapper.findById(vo.getHolderId());
            if (holder != null) {
                vo.setHolderPhone(holder.getPhone());
            }
        } else {
            vo.setHolderPhone(null);
        }
        return vo;
    }

    public List<BookVO> myPublished() {
        Long uid = UserContext.getUserId();
        return bookMapper.listByOwner(uid);
    }

    public List<BookVO> myHolding() {
        Long uid = UserContext.getUserId();
        return bookMapper.listByHolder(uid);
    }

    public void shelf(Long bookId, boolean on) {
        User me = userService.current();
        Book b = bookMapper.findById(bookId);
        if (b == null) throw BizException.of(ErrorCode.NOT_FOUND, "图书不存在");
        if (!b.getOwnerId().equals(me.getId()) && !"ADMIN".equalsIgnoreCase(me.getRole())) {
            throw BizException.of(ErrorCode.FORBIDDEN, "只能由图书发布者或管理员操作上下架");
        }

        if (on) {
            // 上架：如果图书没有正在进行的订单，就回到 IDLE；否则仍保持 IN_PROGRESS
            String status = "IDLE";
            if ("IN_PROGRESS".equalsIgnoreCase(b.getStatus()) || "APPLYING".equalsIgnoreCase(b.getStatus())) {
                status = b.getStatus();
            }
            bookMapper.updateShelf(bookId, 1, status);
        } else {
            // 下架
            bookMapper.updateShelf(bookId, 0, "OFF_SHELF");
        }
    }
}
