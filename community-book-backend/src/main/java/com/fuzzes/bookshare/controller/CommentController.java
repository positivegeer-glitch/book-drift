
package com.fuzzes.bookshare.controller;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.model.dto.CommentAddReq;
import com.fuzzes.bookshare.security.RequireLogin;
import com.fuzzes.bookshare.service.CommentService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/comments")
@RequiredArgsConstructor
public class CommentController {

    private final CommentService commentService;

    @GetMapping
    public ApiResponse<?> list(@RequestParam("bookId") Long bookId) {
        return ApiResponse.ok(commentService.list(bookId));
    }

    @PostMapping
    @RequireLogin
    public ApiResponse<Void> add(@RequestBody @Valid CommentAddReq req) {
        commentService.add(req);
        return ApiResponse.ok();
    }
}
