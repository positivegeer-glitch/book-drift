package com.fuzzes.bookshare.model.vo;

import lombok.Data;

@Data
public class UserVO {
    private Long id;
    private String username;
    private String phone;
    private String nickname;
    private String avatarUrl;
    private String role;
    private String status;
    private Integer creditScore;
}
