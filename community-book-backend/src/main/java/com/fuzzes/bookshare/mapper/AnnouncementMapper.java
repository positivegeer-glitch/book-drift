
package com.fuzzes.bookshare.mapper;

import com.fuzzes.bookshare.model.entity.Announcement;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface AnnouncementMapper {

    @Select("select * from announcement where is_enabled=1 order by id desc")
    List<Announcement> listEnabled();

    @Select("select * from announcement order by id desc")
    List<Announcement> listAll();

    @Insert("insert into announcement(title,content,is_enabled,create_time) values(#{title},#{content},#{isEnabled},now())")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(Announcement a);

    @Delete("delete from announcement where id=#{id}")
    int delete(Long id);
}
