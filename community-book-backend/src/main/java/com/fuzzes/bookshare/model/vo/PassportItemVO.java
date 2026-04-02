package com.fuzzes.bookshare.model.vo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class PassportItemVO {
    private Long orderId;
    private String mode;
    private Long fromUserId;
    private String fromNickname;
    private Long toUserId;
    private String toNickname;
    private LocalDateTime pickupTime;
    private LocalDateTime finishTime;
    private String status;
}
