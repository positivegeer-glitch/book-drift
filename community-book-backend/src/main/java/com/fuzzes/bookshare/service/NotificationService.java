
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.mapper.NotificationMapper;
import com.fuzzes.bookshare.model.entity.Notification;
import com.fuzzes.bookshare.model.vo.NotificationVO;
import com.fuzzes.bookshare.security.UserContext;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class NotificationService {

    private final NotificationMapper notificationMapper;

    public void send(Long userId, String type, String title, String content, Long orderId, Long bookId) {
        Notification n = new Notification();
        n.setUserId(userId);
        n.setType(type);
        n.setTitle(title);
        n.setContent(content);
        n.setRelatedOrderId(orderId);
        n.setRelatedBookId(bookId);
        n.setIsRead(0);
        notificationMapper.insert(n);
    }

    public List<Notification> listMy() {
        Long uid = UserContext.getUserId();
        return notificationMapper.listByUser(uid);
    }

    public void readOne(Long id) {
        Long uid = UserContext.getUserId();
        notificationMapper.markRead(id, uid);
    }

    public void readAll() {
        Long uid = UserContext.getUserId();
        notificationMapper.markReadAll(uid);
    }

    public static NotificationVO toVO(Notification n) {
        NotificationVO vo = new NotificationVO();
        vo.setId(n.getId());
        vo.setType(n.getType());
        vo.setTitle(n.getTitle());
        vo.setContent(n.getContent());
        vo.setRelatedBookId(n.getRelatedBookId());
        vo.setRelatedOrderId(n.getRelatedOrderId());
        vo.setIsRead(n.getIsRead());
        vo.setCreateTime(n.getCreateTime());
        return vo;
    }
}
