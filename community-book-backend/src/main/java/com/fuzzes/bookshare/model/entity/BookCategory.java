package com.fuzzes.bookshare.model.entity;

import lombok.Data;

@Data
public class BookCategory {
    private Long id;
    private String name;
    private Integer sort;
}
