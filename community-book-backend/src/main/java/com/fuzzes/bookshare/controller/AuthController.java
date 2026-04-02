
package com.fuzzes.bookshare.controller;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.model.dto.LoginReq;
import com.fuzzes.bookshare.model.dto.RegisterReq;
import com.fuzzes.bookshare.model.vo.LoginVO;
import com.fuzzes.bookshare.security.RequireLogin;
import com.fuzzes.bookshare.service.AuthService;
import com.fuzzes.bookshare.service.UserService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;
    private final UserService userService;

    @PostMapping("/register")
    public ApiResponse<Void> register(@RequestBody @Valid RegisterReq req) {
        authService.register(req);
        return ApiResponse.ok();
    }

    @PostMapping("/login")
    public ApiResponse<LoginVO> login(@RequestBody @Valid LoginReq req) {
        return ApiResponse.ok(authService.login(req));
    }

    @GetMapping("/me")
    @RequireLogin
    public ApiResponse<?> me() {
        return ApiResponse.ok(userService.me());
    }
}
