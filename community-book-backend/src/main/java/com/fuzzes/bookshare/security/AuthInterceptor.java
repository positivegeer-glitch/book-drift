package com.fuzzes.bookshare.security;

import com.fuzzes.bookshare.common.ApiResponse;
import com.fuzzes.bookshare.common.ErrorCode;
import com.fuzzes.bookshare.mapper.UserMapper;
import com.fuzzes.bookshare.model.entity.User;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import org.springframework.web.method.HandlerMethod;
import org.springframework.web.servlet.HandlerInterceptor;

import java.io.PrintWriter;

@Component
@RequiredArgsConstructor
public class AuthInterceptor implements HandlerInterceptor {

    private final JwtUtil jwtUtil;
    private final UserMapper userMapper;
    private final ObjectMapper objectMapper = new ObjectMapper();

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        try {
            // 1) 尝试解析 token（如果有）
            String auth = request.getHeader("Authorization");
            if (auth != null && auth.startsWith("Bearer ")) {
                String token = auth.substring(7);
                Long userId = jwtUtil.getUserId(token);
                User u = userMapper.findById(userId);
                if (u != null) {
                    UserContext.set(u);
                }
            }

            // 2) 判断是否需要登录/管理员
            if (handler instanceof HandlerMethod hm) {
                boolean needLogin = hm.hasMethodAnnotation(RequireLogin.class)
                        || hm.getBeanType().isAnnotationPresent(RequireLogin.class);
                boolean needAdmin = hm.hasMethodAnnotation(RequireAdmin.class)
                        || hm.getBeanType().isAnnotationPresent(RequireAdmin.class);

                User cu = UserContext.get();
                if (needLogin && cu == null) {
                    writeJson(response, ApiResponse.fail(ErrorCode.UNAUTHORIZED, "未登录或登录已过期"));
                    return false;
                }
                if (needAdmin) {
                    if (cu == null) {
                        writeJson(response, ApiResponse.fail(ErrorCode.UNAUTHORIZED, "未登录或登录已过期"));
                        return false;
                    }
                    if (!"ADMIN".equalsIgnoreCase(cu.getRole())) {
                        writeJson(response, ApiResponse.fail(ErrorCode.FORBIDDEN, "无管理员权限"));
                        return false;
                    }
                }
            }

            return true;
        } catch (Exception e) {
            writeJson(response, ApiResponse.fail(ErrorCode.UNAUTHORIZED, "Token 无效或已过期"));
            return false;
        }
    }

    @Override
    public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object handler, Exception ex) {
        UserContext.clear();
    }

    private void writeJson(HttpServletResponse response, ApiResponse<?> body) throws Exception {
        response.setStatus(200);
        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();
        out.write(objectMapper.writeValueAsString(body));
        out.flush();
        out.close();
    }
}
