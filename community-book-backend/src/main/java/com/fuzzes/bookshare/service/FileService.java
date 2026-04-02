
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.common.BizException;
import com.fuzzes.bookshare.common.ErrorCode;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.util.UUID;

@Service
public class FileService {

    @Value("${app.file.upload-dir:./files}")
    private String uploadDir;

    @Value("${app.file.url-prefix:/files/}")
    private String urlPrefix;

    public String upload(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            throw BizException.of(ErrorCode.PARAM_ERROR, "文件为空");
        }

        String original = file.getOriginalFilename();
        String ext = "";
        if (StringUtils.hasText(original) && original.contains(".")) {
            ext = original.substring(original.lastIndexOf('.'));
        }
        String newName = UUID.randomUUID().toString().replace("-", "") + ext;

        File dir = new File(uploadDir).getAbsoluteFile();
        if (!dir.exists() && !dir.mkdirs()) {
            throw BizException.of(ErrorCode.SERVER_ERROR, "创建上传目录失败：" + dir.getAbsolutePath());
        }

        File dest = new File(dir, newName).getAbsoluteFile();

        try {
            file.transferTo(dest);
        } catch (IOException e) {
            throw BizException.of(ErrorCode.SERVER_ERROR, "保存文件失败：" + e.getMessage());
        }

        String prefix = urlPrefix.endsWith("/") ? urlPrefix : (urlPrefix + "/");
        return prefix + newName;
    }
}
