package com.fuzzes.bookshare.model.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class Announcement {
    private Long id;
    private String title;
    private String content;
    private Integer isEnabled;
    private LocalDateTime createTime;
}
