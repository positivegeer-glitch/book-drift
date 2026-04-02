
package com.fuzzes.bookshare.mapper;

import com.fuzzes.bookshare.model.entity.Notification;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface NotificationMapper {

    @Insert("""
            insert into notification(user_id,type,title,content,related_order_id,related_book_id,is_read,create_time)
            values(#{userId},#{type},#{title},#{content},#{relatedOrderId},#{relatedBookId},#{isRead},now())
            """)
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(Notification n);

    @Select("select * from notification where user_id=#{userId} order by id desc")
    List<Notification> listByUser(Long userId);

    @Update("update notification set is_read=1 where id=#{id} and user_id=#{userId}")
    int markRead(@Param("id") Long id, @Param("userId") Long userId);

    @Update("update notification set is_read=1 where user_id=#{userId}")
    int markReadAll(Long userId);
}
