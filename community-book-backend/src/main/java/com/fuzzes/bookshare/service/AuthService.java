
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.common.BizException;
import com.fuzzes.bookshare.common.ErrorCode;
import com.fuzzes.bookshare.mapper.UserMapper;
import com.fuzzes.bookshare.model.dto.LoginReq;
import com.fuzzes.bookshare.model.dto.RegisterReq;
import com.fuzzes.bookshare.model.entity.User;
import com.fuzzes.bookshare.model.vo.LoginVO;
import com.fuzzes.bookshare.model.vo.UserVO;
import com.fuzzes.bookshare.security.JwtUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserMapper userMapper;
    private final JwtUtil jwtUtil;

    private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

    public void register(RegisterReq req) {
        if (userMapper.findByUsername(req.getUsername()) != null) {
            throw BizException.of(ErrorCode.CONFLICT, "用户名已存在");
        }
        if (userMapper.findByPhone(req.getPhone()) != null) {
            throw BizException.of(ErrorCode.CONFLICT, "手机号已被注册");
        }

        User u = new User();
        u.setUsername(req.getUsername());
        u.setPasswordHash(encoder.encode(req.getPassword()));
        u.setPhone(req.getPhone());
        u.setNickname(req.getNickname());
        u.setAvatarUrl(null);
        u.setRole("USER");
        u.setStatus("NORMAL");
        u.setCreditScore(Consts.CREDIT_INIT);

        userMapper.insert(u);
    }

    public LoginVO login(LoginReq req) {
        User u = userMapper.findByUsername(req.getUsername());
        if (u == null) {
            throw BizException.of(ErrorCode.NOT_FOUND, "用户不存在");
        }
        if ("BANNED".equalsIgnoreCase(u.getStatus())) {
            throw BizException.of(ErrorCode.FORBIDDEN, "账号已被封禁，无法登录");
        }
        if (!encoder.matches(req.getPassword(), u.getPasswordHash())) {
            throw BizException.of(ErrorCode.PARAM_ERROR, "用户名或密码错误");
        }

        userMapper.touchLogin(u.getId());
        String token = jwtUtil.generateToken(u.getId(), u.getRole());

        UserVO vo = UserService.toVO(u);
        return new LoginVO(token, vo);
    }
}
