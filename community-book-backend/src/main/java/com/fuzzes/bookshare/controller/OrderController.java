
package com.fuzzes.bookshare.controller;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.model.dto.BookApplyReq;
import com.fuzzes.bookshare.model.dto.RemarkReq;
import com.fuzzes.bookshare.model.dto.VerifyCodeReq;
import com.fuzzes.bookshare.security.RequireLogin;
import com.fuzzes.bookshare.service.OrderService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/orders")
@RequiredArgsConstructor
@RequireLogin
public class OrderController {

    private final OrderService orderService;

    @PostMapping("/apply")
    public ApiResponse<Map<String, Object>> apply(@RequestBody @Valid BookApplyReq req) {
        Long id = orderService.apply(req);
        return ApiResponse.ok(Map.of("id", id));
    }

    @PostMapping("/{id}/approve")
    public ApiResponse<Void> approve(@PathVariable("id") Long id) {
        orderService.approve(id);
        return ApiResponse.ok();
    }

    @PostMapping("/{id}/reject")
    public ApiResponse<Void> reject(@PathVariable("id") Long id,
                                    @RequestBody(required = false) RemarkReq req) {
        String remark = req == null ? null : req.getRemark();
        orderService.reject(id, remark);
        return ApiResponse.ok();
    }

    @PostMapping("/{id}/pickup/verify")
    public ApiResponse<Void> verifyPickup(@PathVariable("id") Long id,
                                          @RequestBody @Valid VerifyCodeReq req) {
        orderService.verifyPickup(id, req.getCode());
        return ApiResponse.ok();
    }

    @PostMapping("/{id}/return/apply")
    public ApiResponse<Void> applyReturn(@PathVariable("id") Long id) {
        orderService.applyReturn(id);
        return ApiResponse.ok();
    }

    @PostMapping("/{id}/return/verify")
    public ApiResponse<Void> verifyReturn(@PathVariable("id") Long id,
                                          @RequestBody @Valid VerifyCodeReq req) {
        orderService.verifyReturn(id, req.getCode());
        return ApiResponse.ok();
    }

    @PostMapping("/{id}/drift/finish")
    public ApiResponse<Void> finishDrift(@PathVariable("id") Long id) {
        orderService.finishDrift(id);
        return ApiResponse.ok();
    }

    @PostMapping("/{id}/cancel")
    public ApiResponse<Void> cancel(@PathVariable("id") Long id,
                                    @RequestBody(required = false) RemarkReq req) {
        orderService.cancel(id, req == null ? null : req.getRemark());
        return ApiResponse.ok();
    }

    @GetMapping("/my")
    public ApiResponse<?> myOrders() {
        return ApiResponse.ok(orderService.myOrders());
    }
}
