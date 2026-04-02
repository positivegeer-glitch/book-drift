package com.fuzzes.bookshare.model.vo;

import lombok.Data;

@Data
public class BookDetailVO extends BookVO {
    private String isbn;
    private String description;
    private String ownerMessage;

    // 需要登录才返回
    private String holderPhone;

    private Double avgRating;
    private Integer commentCount;
}
