package com.fuzzes.bookshare.model.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class BookOrder {
    private Long id;
    private Long bookId;
    private String mode;      // CIRCULATE/DRIFT
    private String status;    // APPLYING/REJECTED/WAIT_PICKUP/IN_PROGRESS/WAIT_RETURN/FINISHED/CANCELED
    private Long fromUserId;
    private Long toUserId;

    private LocalDateTime applyTime;
    private LocalDateTime approveTime;

    private String pickupCode;
    private LocalDateTime pickupTime;

    private Integer borrowDays;
    private LocalDateTime dueTime;

    private String returnCode;
    private LocalDateTime returnApplyTime;

    private LocalDateTime finishTime;

    private Integer penaltyDays;
    private String remark;

    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
