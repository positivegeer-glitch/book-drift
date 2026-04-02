package com.fuzzes.bookshare.model.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class QuizRecord {
    private Long id;
    private Long userId;
    private String sessionId;
    private Long questionId;
    private String answerGiven;
    private Integer isCorrect;
    private LocalDateTime createTime;
}
