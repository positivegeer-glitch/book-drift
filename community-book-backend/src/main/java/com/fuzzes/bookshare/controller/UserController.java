
package com.fuzzes.bookshare.controller;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.model.dto.ChangePasswordReq;
import com.fuzzes.bookshare.model.dto.UpdateProfileReq;
import com.fuzzes.bookshare.security.RequireLogin;
import com.fuzzes.bookshare.service.UserService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
@RequireLogin
public class UserController {

    private final UserService userService;

    @PutMapping("/profile")
    public ApiResponse<Void> updateProfile(@RequestBody @Valid UpdateProfileReq req) {
        userService.updateProfile(req);
        return ApiResponse.ok();
    }

    @PutMapping("/password")
    public ApiResponse<Void> changePassword(@RequestBody @Valid ChangePasswordReq req) {
        userService.changePassword(req);
        return ApiResponse.ok();
    }
}
