
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.common.BizException;
import com.fuzzes.bookshare.common.ErrorCode;
import com.fuzzes.bookshare.mapper.*;
import com.fuzzes.bookshare.model.dto.AnnouncementAddReq;
import com.fuzzes.bookshare.model.dto.QuizQuestionAddReq;
import com.fuzzes.bookshare.model.entity.*;
import com.fuzzes.bookshare.model.vo.BookVO;
import com.fuzzes.bookshare.model.vo.DashboardVO;
import com.fuzzes.bookshare.model.vo.OrderVO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Service
@RequiredArgsConstructor
public class AdminService {

    private final UserMapper userMapper;
    private final BookMapper bookMapper;
    private final OrderMapper orderMapper;
    private final AnnouncementMapper announcementMapper;
    private final QuizMapper quizMapper;

    private final OrderService orderService;

    public DashboardVO dashboard() {
        DashboardVO vo = new DashboardVO();
        vo.setUserTotal(userMapper.countAll());
        vo.setBookTotal(bookMapper.countAll());
        vo.setOrderTotal(orderMapper.countAll());

        vo.setConditionPie(bookMapper.countByCondition());

        // 近7日活跃：last_login_time 分组统计
        List<Map<String, Object>> db = userMapper.listActiveLast7Days();
        Map<String, Long> map = new HashMap<>();
        for (Map<String, Object> row : db) {
            Object day = row.get("day");
            Object cnt = row.get("cnt");
            if (day != null && cnt != null) {
                map.put(String.valueOf(day), ((Number) cnt).longValue());
            }
        }

        List<String> days = new ArrayList<>();
        List<Long> counts = new ArrayList<>();
        LocalDate today = LocalDate.now();
        DateTimeFormatter fmt = DateTimeFormatter.ofPattern("yyyy-MM-dd");
        for (int i = 6; i >= 0; i--) {
            LocalDate d = today.minusDays(i);
            String key = d.format(fmt);
            days.add(key);
            counts.add(map.getOrDefault(key, 0L));
        }
        vo.setActiveDays(days);
        vo.setActiveCounts(counts);

        return vo;
    }

    public List<User> users(String keyword) {
        return userMapper.list(keyword);
    }

    public void banUser(Long userId) {
        userMapper.updateStatus(userId, "BANNED");
    }

    public void unbanUser(Long userId) {
        userMapper.updateStatus(userId, "NORMAL");
    }

    public List<BookVO> books(String keyword, Integer onShelf) {
        return bookMapper.listAdmin(keyword, onShelf);
    }

    public void disableBook(Long bookId) {
        bookMapper.updateShelf(bookId, 0, "OFF_SHELF");
    }

    public void enableBook(Long bookId) {
        Book b = bookMapper.findById(bookId);
        if (b == null) throw BizException.of(ErrorCode.NOT_FOUND, "图书不存在");
        // 上架：如果在借阅中/申请中，保持原状态；否则回到IDLE
        String status = b.getStatus();
        if (!"IN_PROGRESS".equalsIgnoreCase(status) && !"APPLYING".equalsIgnoreCase(status)) {
            status = "IDLE";
        }
        bookMapper.updateShelf(bookId, 1, status);
    }

    public List<OrderVO> orders(String keyword, String status, String mode) {
        return orderMapper.listAdmin(keyword, status, mode);
    }

    @Transactional
    public void forceCancelOrder(Long orderId) {
        // 复用业务逻辑：管理员也能取消
        orderService.cancel(orderId, "管理员强制取消");
    }

    @Transactional
    public void forceFinishOrder(Long orderId) {
        BookOrder o = orderMapper.findById(orderId);
        if (o == null) throw BizException.of(ErrorCode.NOT_FOUND, "订单不存在");
        if (!"IN_PROGRESS".equalsIgnoreCase(o.getStatus())) {
            throw BizException.of(ErrorCode.CONFLICT, "只有进行中的订单才能强制结束");
        }

        if ("CIRCULATE".equalsIgnoreCase(o.getMode())) {
            // 循环借阅：管理员直接结束，并把书归还给原主
            orderMapper.finish(orderId, "FINISHED", java.time.LocalDateTime.now());
            Book b = bookMapper.findById(o.getBookId());
            if (b != null) {
                bookMapper.updateHolder(b.getId(), b.getOwnerId());
                String nextStatus = (b.getOnShelf() != null && b.getOnShelf() == 1) ? "IDLE" : "OFF_SHELF";
                bookMapper.updateStatus(b.getId(), nextStatus);
            }
        } else {
            // 漂流：结束订单，书仍由当前持书人持有，状态回闲置
            orderMapper.finish(orderId, "FINISHED", java.time.LocalDateTime.now());
            Book b = bookMapper.findById(o.getBookId());
            if (b != null) {
                String nextStatus = (b.getOnShelf() != null && b.getOnShelf() == 1) ? "IDLE" : "OFF_SHELF";
                bookMapper.updateStatus(b.getId(), nextStatus);
            }
        }
    }

    public List<Announcement> announcements() {
        return announcementMapper.listAll();
    }

    public void addAnnouncement(AnnouncementAddReq req) {
        Announcement a = new Announcement();
        a.setTitle(req.getTitle());
        a.setContent(req.getContent());
        a.setIsEnabled(req.getIsEnabled() == null ? 1 : req.getIsEnabled());
        announcementMapper.insert(a);
    }

    public void deleteAnnouncement(Long id) {
        announcementMapper.delete(id);
    }

    public List<QuizQuestion> quizQuestions() {
        return quizMapper.listAll();
    }

    public void addQuizQuestion(QuizQuestionAddReq req) {
        QuizQuestion q = new QuizQuestion();
        q.setType(req.getType());
        q.setQuestion(req.getQuestion());
        q.setOptionA(req.getOptionA());
        q.setOptionB(req.getOptionB());
        q.setOptionC(req.getOptionC());
        q.setOptionD(req.getOptionD());
        q.setAnswer(req.getAnswer());
        quizMapper.insert(q);
    }

    public void deleteQuizQuestion(Long id) {
        quizMapper.delete(id);
    }
}
