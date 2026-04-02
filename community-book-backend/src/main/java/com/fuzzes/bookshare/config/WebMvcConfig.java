package com.fuzzes.bookshare.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.io.File;

@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    // ✅ 统一读 app.file.upload-dir（与你 FileService 一致）
    @Value("${app.file.upload-dir:./files}")
    private String uploadDir;

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 转成绝对路径 + 确保以分隔符结尾
        String dir = new File(uploadDir).getAbsolutePath() + File.separator;

        registry.addResourceHandler("/files/**")
                .addResourceLocations("file:" + dir);
    }
}
