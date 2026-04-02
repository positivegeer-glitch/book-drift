
package com.fuzzes.bookshare.controller;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.model.dto.QuizSubmitReq;
import com.fuzzes.bookshare.security.RequireLogin;
import com.fuzzes.bookshare.service.QuizService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/quiz")
@RequiredArgsConstructor
@RequireLogin
public class QuizController {

    private final QuizService quizService;

    @GetMapping("/start")
    public ApiResponse<?> start() {
        return ApiResponse.ok(quizService.start());
    }

    @PostMapping("/submit")
    public ApiResponse<?> submit(@RequestBody @Valid QuizSubmitReq req) {
        return ApiResponse.ok(quizService.submit(req));
    }
}
