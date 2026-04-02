
package com.fuzzes.bookshare.controller;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.service.OrderService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/passport")
@RequiredArgsConstructor
public class PassportController {

    private final OrderService orderService;

    @GetMapping("/{bookId}")
    public ApiResponse<?> passport(@PathVariable("bookId") Long bookId) {
        return ApiResponse.ok(orderService.passport(bookId));
    }
}
