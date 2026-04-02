package com.fuzzes.bookshare.model.vo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class OrderVO {
    private Long id;
    private Long bookId;
    private String bookTitle;
    private String bookCoverUrl;
    private String mode;
    private String status;

    private Long fromUserId;
    private String fromNickname;

    private Long toUserId;
    private String toNickname;

    private Integer borrowDays;
    private String pickupCode;
    private String returnCode;

    private LocalDateTime applyTime;
    private LocalDateTime approveTime;
    private LocalDateTime pickupTime;
    private LocalDateTime dueTime;
    private LocalDateTime returnApplyTime;
    private LocalDateTime finishTime;

    private Integer penaltyDays;
}
