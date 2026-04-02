package com.fuzzes.bookshare.model.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class QuizQuestionAddReq {
    @NotBlank
    private String type; // SINGLE/TRUEFALSE

    @NotBlank
    @Size(max = 300)
    private String question;

    @NotBlank
    @Size(max = 200)
    private String optionA;

    @NotBlank
    @Size(max = 200)
    private String optionB;

    @Size(max = 200)
    private String optionC;

    @Size(max = 200)
    private String optionD;

    @NotBlank
    private String answer; // A/B/C/D or T/F
}
