package com.fuzzes.bookshare.model.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class User {
    private Long id;
    private String username;
    private String passwordHash;
    private String phone;
    private String nickname;
    private String avatarUrl;
    private String role;    // USER/ADMIN
    private String status;  // NORMAL/BANNED
    private Integer creditScore;
    private LocalDateTime lastLoginTime;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
