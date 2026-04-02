package com.fuzzes.bookshare.model.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class ChangePasswordReq {
    @NotBlank
    private String oldPassword;

    @NotBlank
    @Size(min = 6, max = 30)
    private String newPassword;
}
