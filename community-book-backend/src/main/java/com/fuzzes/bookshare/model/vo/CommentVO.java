package com.fuzzes.bookshare.model.vo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class CommentVO {
    private Long id;
    private Long bookId;
    private Long userId;
    private String nickname;
    private String avatarUrl;
    private Integer rating;
    private String content;
    private LocalDateTime createTime;
}
