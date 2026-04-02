
package com.fuzzes.bookshare.controller;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.model.dto.BookPublishReq;
import com.fuzzes.bookshare.security.RequireLogin;
import com.fuzzes.bookshare.service.BookService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/books")
@RequiredArgsConstructor
public class BookController {

    private final BookService bookService;

    @GetMapping
    public ApiResponse<?> list(@RequestParam(value = "keyword", required = false) String keyword,
                               @RequestParam(value = "categoryId", required = false) Long categoryId,
                               @RequestParam(value = "mode", required = false) String mode) {
        return ApiResponse.ok(bookService.listPublic(keyword, categoryId, mode));
    }

    @GetMapping("/{id}")
    public ApiResponse<?> detail(@PathVariable("id") Long id) {
        return ApiResponse.ok(bookService.detail(id));
    }

    @PostMapping
    @RequireLogin
    public ApiResponse<Map<String, Object>> publish(@RequestBody @Valid BookPublishReq req) {
        Long id = bookService.publish(req);
        return ApiResponse.ok(Map.of("id", id));
    }

    @GetMapping("/my/published")
    @RequireLogin
    public ApiResponse<?> myPublished() {
        return ApiResponse.ok(bookService.myPublished());
    }

    @GetMapping("/my/holding")
    @RequireLogin
    public ApiResponse<?> myHolding() {
        return ApiResponse.ok(bookService.myHolding());
    }

    @PutMapping("/{id}/shelf")
    @RequireLogin
    public ApiResponse<Void> shelf(@PathVariable("id") Long id,
                                   @RequestParam("on") boolean on) {
        bookService.shelf(id, on);
        return ApiResponse.ok();
    }
}
