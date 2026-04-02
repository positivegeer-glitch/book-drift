
package com.fuzzes.bookshare.mapper;

import com.fuzzes.bookshare.model.entity.BookComment;
import com.fuzzes.bookshare.model.vo.CommentVO;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface CommentMapper {

    @Insert("""
            insert into book_comment(book_id,user_id,rating,content,create_time)
            values(#{bookId},#{userId},#{rating},#{content},now())
            """)
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(BookComment c);

    @Select("""
            select
              c.id,c.book_id as bookId,c.user_id as userId,u.nickname,u.avatar_url as avatarUrl,
              c.rating,c.content,c.create_time as createTime
            from book_comment c
            left join sys_user u on c.user_id=u.id
            where c.book_id=#{bookId}
            order by c.id desc
            """)
    List<CommentVO> listByBook(Long bookId);

    @Select("select count(*) from book_comment where book_id=#{bookId}")
    int countByBook(Long bookId);

    @Select("select ifnull(avg(rating),0) from book_comment where book_id=#{bookId}")
    double avgRating(Long bookId);
}
