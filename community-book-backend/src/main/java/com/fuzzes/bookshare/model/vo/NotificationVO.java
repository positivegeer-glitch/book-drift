package com.fuzzes.bookshare.model.vo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class NotificationVO {
    private Long id;
    private String type;
    private String title;
    private String content;
    private Long relatedOrderId;
    private Long relatedBookId;
    private Integer isRead;
    private LocalDateTime createTime;
}
