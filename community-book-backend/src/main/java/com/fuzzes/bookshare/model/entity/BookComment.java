package com.fuzzes.bookshare.model.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class BookComment {
    private Long id;
    private Long bookId;
    private Long userId;
    private Integer rating;
    private String content;
    private LocalDateTime createTime;
}
