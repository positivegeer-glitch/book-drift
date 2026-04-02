
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.common.BizException;
import com.fuzzes.bookshare.common.ErrorCode;
import com.fuzzes.bookshare.mapper.UserMapper;
import com.fuzzes.bookshare.model.dto.ChangePasswordReq;
import com.fuzzes.bookshare.model.dto.UpdateProfileReq;
import com.fuzzes.bookshare.model.entity.User;
import com.fuzzes.bookshare.model.vo.UserVO;
import com.fuzzes.bookshare.security.UserContext;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class UserService {

    private final UserMapper userMapper;
    private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

    public User current() {
        User u = UserContext.get();
        if (u == null) {
            throw BizException.of(ErrorCode.UNAUTHORIZED, "未登录");
        }
        // 重新查一次，保证数据最新
        User db = userMapper.findById(u.getId());
        if (db == null) {
            throw BizException.of(ErrorCode.UNAUTHORIZED, "用户不存在");
        }
        return db;
    }

    public UserVO me() {
        return toVO(current());
    }

    public void updateProfile(UpdateProfileReq req) {
        User me = current();

        User other = userMapper.findByPhone(req.getPhone());
        if (other != null && !other.getId().equals(me.getId())) {
            throw BizException.of(ErrorCode.CONFLICT, "手机号已被其他账号占用");
        }

        User upd = new User();
        upd.setId(me.getId());
        upd.setNickname(req.getNickname());
        upd.setPhone(req.getPhone());
        upd.setAvatarUrl(req.getAvatarUrl());
        userMapper.updateProfile(upd);
    }

    public void changePassword(ChangePasswordReq req) {
        User me = current();
        if (!encoder.matches(req.getOldPassword(), me.getPasswordHash())) {
            throw BizException.of(ErrorCode.PARAM_ERROR, "旧密码不正确");
        }
        userMapper.updatePassword(me.getId(), encoder.encode(req.getNewPassword()));
    }

    public int addCredit(Long userId, int delta) {
        User u = userMapper.findById(userId);
        if (u == null) {
            throw BizException.of(ErrorCode.NOT_FOUND, "用户不存在");
        }
        int cur = u.getCreditScore() == null ? 0 : u.getCreditScore();
        int next = cur + delta;
        if (next > Consts.CREDIT_MAX) next = Consts.CREDIT_MAX;
        if (next < 0) next = 0;

        userMapper.updateCreditScore(userId, next);
        return next;
    }

    public static UserVO toVO(User u) {
        UserVO vo = new UserVO();
        vo.setId(u.getId());
        vo.setUsername(u.getUsername());
        vo.setPhone(u.getPhone());
        vo.setNickname(u.getNickname());
        vo.setAvatarUrl(u.getAvatarUrl());
        vo.setRole(u.getRole());
        vo.setStatus(u.getStatus());
        vo.setCreditScore(u.getCreditScore());
        return vo;
    }
}
