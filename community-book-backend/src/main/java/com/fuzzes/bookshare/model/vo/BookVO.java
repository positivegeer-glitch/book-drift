package com.fuzzes.bookshare.model.vo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class BookVO {
    private Long id;
    private String title;
    private String author;
    private String coverUrl;
    private String mode;
    private String conditionLevel;
    private Long categoryId;
    private String categoryName;

    private Long ownerId;
    private String ownerNickname;

    private Long holderId;
    private String holderNickname;

    private String status;
    private Integer onShelf;

    private LocalDateTime createTime;
}
