
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.mapper.BookMapper;
import com.fuzzes.bookshare.mapper.OrderMapper;
import com.fuzzes.bookshare.model.entity.Book;
import com.fuzzes.bookshare.model.entity.BookOrder;
import lombok.RequiredArgsConstructor;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;

@Service
@RequiredArgsConstructor
public class TaskService {

    private final OrderMapper orderMapper;
    private final BookMapper bookMapper;
    private final UserService userService;
    private final NotificationService notificationService;

    /**
     * 每日凌晨0点执行：
     * - 循环借阅：到期前2天、1天提醒；超期每天扣3分并警告
     * - 爱心漂流：第28/29/30天提醒传递；超期每天扣3分并警告
     */
    @Scheduled(cron = "0 0 0 * * ?")
    public void dailyScan() {
        List<BookOrder> list = orderMapper.listInProgressWithDue();
        LocalDate today = LocalDate.now();

        for (BookOrder o : list) {
            if (o.getDueTime() == null || o.getPickupTime() == null) continue;

            LocalDate dueDate = o.getDueTime().toLocalDate();
            LocalDate pickupDate = o.getPickupTime().toLocalDate();

            Book b = bookMapper.findById(o.getBookId());
            String bookTitle = b == null ? "" : b.getTitle();

            if ("CIRCULATE".equalsIgnoreCase(o.getMode())) {
                long daysLeft = ChronoUnit.DAYS.between(today, dueDate);
                if (daysLeft == 2 || daysLeft == 1) {
                    notificationService.send(o.getToUserId(),
                            "DUE_REMIND",
                            "借阅临期提醒",
                            "你借阅的《" + bookTitle + "》距离到期还有 " + daysLeft + " 天，请及时发起归还。",
                            o.getId(), o.getBookId());
                }
            } else {
                // DRIFT
                long passed = ChronoUnit.DAYS.between(pickupDate, today) + 1; // 含当天
                if (passed == 28 || passed == 29 || passed == 30) {
                    notificationService.send(o.getToUserId(),
                            "DRIFT_REMIND",
                            "漂流传递提醒",
                            "你持有的漂流书《" + bookTitle + "》已第 " + passed + " 天，请尽快读完并点击【传递】结束当前漂流。",
                            o.getId(), o.getBookId());
                }
            }

            // 超期扣分：today > dueDate
            if (today.isAfter(dueDate)) {
                int overdueDays = (int) ChronoUnit.DAYS.between(dueDate, today);
                int already = o.getPenaltyDays() == null ? 0 : o.getPenaltyDays();
                int need = overdueDays - already;
                if (need > 0) {
                    int delta = -need * Consts.OVERDUE_PENALTY_PER_DAY;
                    int newScore = userService.addCredit(o.getToUserId(), delta);

                    // 更新已扣天数
                    orderMapper.updatePenaltyDays(o.getId(), overdueDays);

                    notificationService.send(o.getToUserId(),
                            "OVERDUE_WARN",
                            "超期警告与扣分",
                            "《" + bookTitle + "》已超期 " + overdueDays + " 天，本次扣除信用分 " + (-delta) + " 分，当前信用分：" + newScore + "。",
                            o.getId(), o.getBookId());
                }
            }
        }
    }
}
