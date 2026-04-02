
package com.fuzzes.bookshare.controller;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.model.dto.AnnouncementAddReq;
import com.fuzzes.bookshare.model.dto.QuizQuestionAddReq;
import com.fuzzes.bookshare.security.RequireAdmin;
import com.fuzzes.bookshare.service.AdminService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
@RequireAdmin
public class AdminController {

    private final AdminService adminService;

    @GetMapping("/dashboard")
    public ApiResponse<?> dashboard() {
        return ApiResponse.ok(adminService.dashboard());
    }

    @GetMapping("/users")
    public ApiResponse<?> users(@RequestParam(value = "keyword", required = false) String keyword) {
        return ApiResponse.ok(adminService.users(keyword));
    }

    @PostMapping("/users/{id}/ban")
    public ApiResponse<Void> ban(@PathVariable("id") Long id) {
        adminService.banUser(id);
        return ApiResponse.ok();
    }

    @PostMapping("/users/{id}/unban")
    public ApiResponse<Void> unban(@PathVariable("id") Long id) {
        adminService.unbanUser(id);
        return ApiResponse.ok();
    }

    @GetMapping("/books")
    public ApiResponse<?> books(@RequestParam(value = "keyword", required = false) String keyword,
                                @RequestParam(value = "onShelf", required = false) Integer onShelf) {
        return ApiResponse.ok(adminService.books(keyword, onShelf));
    }

    @PostMapping("/books/{id}/disable")
    public ApiResponse<Void> disableBook(@PathVariable("id") Long id) {
        adminService.disableBook(id);
        return ApiResponse.ok();
    }

    @PostMapping("/books/{id}/enable")
    public ApiResponse<Void> enableBook(@PathVariable("id") Long id) {
        adminService.enableBook(id);
        return ApiResponse.ok();
    }

    @GetMapping("/orders")
    public ApiResponse<?> orders(@RequestParam(value = "keyword", required = false) String keyword,
                                 @RequestParam(value = "status", required = false) String status,
                                 @RequestParam(value = "mode", required = false) String mode) {
        return ApiResponse.ok(adminService.orders(keyword, status, mode));
    }

    @PostMapping("/orders/{id}/forceCancel")
    public ApiResponse<Void> forceCancel(@PathVariable("id") Long id) {
        adminService.forceCancelOrder(id);
        return ApiResponse.ok();
    }

    @PostMapping("/orders/{id}/forceFinish")
    public ApiResponse<Void> forceFinish(@PathVariable("id") Long id) {
        adminService.forceFinishOrder(id);
        return ApiResponse.ok();
    }

    @GetMapping("/announcements")
    public ApiResponse<?> announcements() {
        return ApiResponse.ok(adminService.announcements());
    }

    @PostMapping("/announcements")
    public ApiResponse<Void> addAnnouncement(@RequestBody @Valid AnnouncementAddReq req) {
        adminService.addAnnouncement(req);
        return ApiResponse.ok();
    }

    @DeleteMapping("/announcements/{id}")
    public ApiResponse<Void> deleteAnnouncement(@PathVariable("id") Long id) {
        adminService.deleteAnnouncement(id);
        return ApiResponse.ok();
    }

    @GetMapping("/quiz/questions")
    public ApiResponse<?> quizQuestions() {
        return ApiResponse.ok(adminService.quizQuestions());
    }

    @PostMapping("/quiz/questions")
    public ApiResponse<Void> addQuizQuestion(@RequestBody @Valid QuizQuestionAddReq req) {
        adminService.addQuizQuestion(req);
        return ApiResponse.ok();
    }

    @DeleteMapping("/quiz/questions/{id}")
    public ApiResponse<Void> deleteQuizQuestion(@PathVariable("id") Long id) {
        adminService.deleteQuizQuestion(id);
        return ApiResponse.ok();
    }
}
