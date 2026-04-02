package com.fuzzes.bookshare.model.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class QuizQuestion {
    private Long id;
    private String type; // SINGLE / TRUEFALSE
    private String question;
    private String optionA;
    private String optionB;
    private String optionC;
    private String optionD;
    private String answer; // A/B/C/D or T/F
    private LocalDateTime createTime;
}
