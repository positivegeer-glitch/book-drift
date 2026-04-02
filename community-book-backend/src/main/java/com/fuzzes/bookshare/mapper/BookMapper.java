
package com.fuzzes.bookshare.mapper;

import com.fuzzes.bookshare.model.entity.Book;
import com.fuzzes.bookshare.model.vo.BookDetailVO;
import com.fuzzes.bookshare.model.vo.BookVO;
import org.apache.ibatis.annotations.*;

import java.util.List;
import java.util.Map;

@Mapper
public interface BookMapper {

    @Insert("""
            insert into book(title,author,isbn,description,category_id,condition_level,mode,cover_url,owner_id,holder_id,owner_message,status,on_shelf,create_time,update_time)
            values(#{title},#{author},#{isbn},#{description},#{categoryId},#{conditionLevel},#{mode},#{coverUrl},#{ownerId},#{holderId},#{ownerMessage},#{status},#{onShelf},now(),now())
            """)
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(Book b);

    @Select("select * from book where id=#{id}")
    Book findById(Long id);

    @Update("""
            update book set
              title=#{title}, author=#{author}, isbn=#{isbn}, description=#{description},
              category_id=#{categoryId}, condition_level=#{conditionLevel}, mode=#{mode},
              cover_url=#{coverUrl}, owner_message=#{ownerMessage},
              status=#{status}, on_shelf=#{onShelf}, update_time=now()
            where id=#{id}
            """)
    int update(Book b);

    @Update("update book set status=#{status}, update_time=now() where id=#{id}")
    int updateStatus(@Param("id") Long id, @Param("status") String status);

    @Update("update book set on_shelf=#{onShelf}, status=#{status}, update_time=now() where id=#{id}")
    int updateShelf(@Param("id") Long id, @Param("onShelf") Integer onShelf, @Param("status") String status);

    @Update("update book set holder_id=#{holderId}, update_time=now() where id=#{id}")
    int updateHolder(@Param("id") Long id, @Param("holderId") Long holderId);

    @Select("""
            <script>
            select
              b.id,b.title,b.author,b.cover_url as coverUrl,b.mode,b.condition_level as conditionLevel,
              b.category_id as categoryId,c.name as categoryName,
              b.owner_id as ownerId,ou.nickname as ownerNickname,
              b.holder_id as holderId,hu.nickname as holderNickname,
              b.status,b.on_shelf as onShelf,b.create_time as createTime
            from book b
            left join book_category c on b.category_id=c.id
            left join sys_user ou on b.owner_id=ou.id
            left join sys_user hu on b.holder_id=hu.id
            <where>
              and b.on_shelf=1
              and b.status!='OFF_SHELF'
              <if test="keyword!=null and keyword!=''">
                and (b.title like concat('%',#{keyword},'%') or b.author like concat('%',#{keyword},'%'))
              </if>
              <if test="categoryId!=null">
                and b.category_id=#{categoryId}
              </if>
              <if test="mode!=null and mode!=''">
                and b.mode=#{mode}
              </if>
            </where>
            order by b.create_time desc
            </script>
            """)
    List<BookVO> listPublic(@Param("keyword") String keyword,
                            @Param("categoryId") Long categoryId,
                            @Param("mode") String mode);

    @Select("""
            select
              b.id,b.title,b.author,b.cover_url as coverUrl,b.mode,b.condition_level as conditionLevel,
              b.category_id as categoryId,c.name as categoryName,
              b.owner_id as ownerId,ou.nickname as ownerNickname,
              b.holder_id as holderId,hu.nickname as holderNickname,
              b.status,b.on_shelf as onShelf,b.create_time as createTime,
              b.isbn,b.description,b.owner_message as ownerMessage
            from book b
            left join book_category c on b.category_id=c.id
            left join sys_user ou on b.owner_id=ou.id
            left join sys_user hu on b.holder_id=hu.id
            where b.id=#{id}
            """)
    BookDetailVO findDetail(Long id);

    @Select("""
            select
              b.id,b.title,b.author,b.cover_url as coverUrl,b.mode,b.condition_level as conditionLevel,
              b.category_id as categoryId,c.name as categoryName,
              b.owner_id as ownerId,ou.nickname as ownerNickname,
              b.holder_id as holderId,hu.nickname as holderNickname,
              b.status,b.on_shelf as onShelf,b.create_time as createTime
            from book b
            left join book_category c on b.category_id=c.id
            left join sys_user ou on b.owner_id=ou.id
            left join sys_user hu on b.holder_id=hu.id
            where b.owner_id=#{userId}
            order by b.create_time desc
            """)
    List<BookVO> listByOwner(Long userId);

    @Select("""
            select
              b.id,b.title,b.author,b.cover_url as coverUrl,b.mode,b.condition_level as conditionLevel,
              b.category_id as categoryId,c.name as categoryName,
              b.owner_id as ownerId,ou.nickname as ownerNickname,
              b.holder_id as holderId,hu.nickname as holderNickname,
              b.status,b.on_shelf as onShelf,b.create_time as createTime
            from book b
            left join book_category c on b.category_id=c.id
            left join sys_user ou on b.owner_id=ou.id
            left join sys_user hu on b.holder_id=hu.id
            where b.holder_id=#{userId}
            order by b.update_time desc
            """)
    List<BookVO> listByHolder(Long userId);

    @Select("""
            <script>
            select
              b.id,b.title,b.author,b.cover_url as coverUrl,b.mode,b.condition_level as conditionLevel,
              b.category_id as categoryId,c.name as categoryName,
              b.owner_id as ownerId,ou.nickname as ownerNickname,
              b.holder_id as holderId,hu.nickname as holderNickname,
              b.status,b.on_shelf as onShelf,b.create_time as createTime
            from book b
            left join book_category c on b.category_id=c.id
            left join sys_user ou on b.owner_id=ou.id
            left join sys_user hu on b.holder_id=hu.id
            <where>
              <if test="keyword!=null and keyword!=''">
                and (b.title like concat('%',#{keyword},'%') or b.author like concat('%',#{keyword},'%'))
              </if>
              <if test="onShelf!=null">
                and b.on_shelf=#{onShelf}
              </if>
            </where>
            order by b.id desc
            </script>
            """)
    List<BookVO> listAdmin(@Param("keyword") String keyword, @Param("onShelf") Integer onShelf);

    @Select("select count(*) from book")
    long countAll();

    @Select("select condition_level as name, count(*) as value from book group by condition_level")
    List<Map<String, Object>> countByCondition();
}
