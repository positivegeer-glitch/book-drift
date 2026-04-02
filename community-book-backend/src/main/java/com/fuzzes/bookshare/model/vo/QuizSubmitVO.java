package com.fuzzes.bookshare.model.vo;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class QuizSubmitVO {
    private int total;
    private int correct;
    private int addedScore;
    private int newCreditScore;
}
