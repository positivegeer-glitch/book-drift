package com.fuzzes.bookshare.model.dto;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class BookApplyReq {

    @NotNull(message = "bookId不能为空")
    private Long bookId;

    // 循环借阅时必填（1-60天），漂流模式忽略
    @Min(value = 1, message = "借阅天数至少1天")
    @Max(value = 60, message = "借阅天数最多60天")
    private Integer borrowDays;
}
