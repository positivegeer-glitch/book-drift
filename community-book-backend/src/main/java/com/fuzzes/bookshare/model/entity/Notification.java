package com.fuzzes.bookshare.model.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class Notification {
    private Long id;
    private Long userId;
    private String type;
    private String title;
    private String content;
    private Long relatedOrderId;
    private Long relatedBookId;
    private Integer isRead;
    private LocalDateTime createTime;
}
