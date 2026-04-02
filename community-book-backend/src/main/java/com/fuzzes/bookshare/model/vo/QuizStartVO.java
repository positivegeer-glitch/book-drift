package com.fuzzes.bookshare.model.vo;

import lombok.Data;

import java.util.List;

@Data
public class QuizStartVO {
    private String sessionId;
    private List<QuestionItem> questions;

    @Data
    public static class QuestionItem {
        private Long id;
        private String type;
        private String question;
        private String optionA;
        private String optionB;
        private String optionC;
        private String optionD;
    }
}
