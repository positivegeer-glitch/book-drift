
package com.fuzzes.bookshare.controller;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.security.RequireLogin;
import com.fuzzes.bookshare.service.FileService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.Map;

@RestController
@RequestMapping("/api/files")
@RequiredArgsConstructor
public class FileController {

    private final FileService fileService;

    @PostMapping("/upload")
    @RequireLogin
    public ApiResponse<Map<String, Object>> upload(@RequestParam("file") MultipartFile file) {
        String url = fileService.upload(file);
        return ApiResponse.ok(Map.of("url", url));
    }
}
