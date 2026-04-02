package com.fuzzes.bookshare.model.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import lombok.Data;

@Data
public class VerifyCodeReq {
    @NotBlank(message = "code不能为空")
    @Pattern(regexp = "^\\d{6}$", message = "code必须为6位数字")
    private String code;
}
