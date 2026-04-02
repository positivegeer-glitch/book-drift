package com.fuzzes.bookshare.model.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class Book {
    private Long id;
    private String title;
    private String author;
    private String isbn;
    private String description;
    private Long categoryId;
    private String conditionLevel; // NEW/GOOD/FAIR/POOR
    private String mode;           // CIRCULATE/DRIFT
    private String coverUrl;
    private Long ownerId;
    private Long holderId;
    private String ownerMessage;
    private String status;         // IDLE/APPLYING/IN_PROGRESS/OFF_SHELF
    private Integer onShelf;       // 1/0
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
