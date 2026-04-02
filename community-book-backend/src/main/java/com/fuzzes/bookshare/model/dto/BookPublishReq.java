package com.fuzzes.bookshare.model.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class BookPublishReq {

    @NotBlank(message = "书名不能为空")
    @Size(max = 100)
    private String title;

    @NotBlank(message = "作者不能为空")
    @Size(max = 100)
    private String author;

    private String isbn;

    private String description;

    private Long categoryId;

    @NotBlank(message = "成色不能为空")
    private String conditionLevel; // NEW/GOOD/FAIR/POOR

    @NotBlank(message = "流转模式不能为空")
    private String mode; // CIRCULATE/DRIFT

    // 支持：网络链接 或 上传后返回的 /files/xxx.jpg
    private String coverUrl;

    @Size(max = 255)
    private String ownerMessage;
}
