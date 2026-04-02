
package com.fuzzes.bookshare.controller;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.security.RequireLogin;
import com.fuzzes.bookshare.service.NotificationService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/notifications")
@RequiredArgsConstructor
@RequireLogin
public class NotificationController {

    private final NotificationService notificationService;

    @GetMapping
    public ApiResponse<?> list() {
        var list = notificationService.listMy().stream()
                .map(NotificationService::toVO)
                .collect(Collectors.toList());
        return ApiResponse.ok(list);
    }

    @PostMapping("/readAll")
    public ApiResponse<Void> readAll() {
        notificationService.readAll();
        return ApiResponse.ok();
    }

    @PostMapping("/{id}/read")
    public ApiResponse<Void> readOne(@PathVariable("id") Long id) {
        notificationService.readOne(id);
        return ApiResponse.ok();
    }
}
