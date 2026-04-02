
package com.fuzzes.bookshare.mapper;

import com.fuzzes.bookshare.model.entity.User;
import org.apache.ibatis.annotations.*;

import java.util.List;
import java.util.Map;

@Mapper
public interface UserMapper {

    @Select("select * from sys_user where id=#{id}")
    User findById(Long id);

    @Select("select * from sys_user where username=#{username}")
    User findByUsername(String username);

    @Select("select * from sys_user where phone=#{phone}")
    User findByPhone(String phone);

    @Insert("insert into sys_user(username,password_hash,phone,nickname,avatar_url,role,status,credit_score,create_time,update_time) " +
            "values(#{username},#{passwordHash},#{phone},#{nickname},#{avatarUrl},#{role},#{status},#{creditScore},now(),now())")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(User u);

    @Update("update sys_user set last_login_time=now(), update_time=now() where id=#{id}")
    int touchLogin(Long id);

    @Update("update sys_user set nickname=#{nickname}, phone=#{phone}, avatar_url=#{avatarUrl}, update_time=now() where id=#{id}")
    int updateProfile(User u);

    @Update("update sys_user set password_hash=#{passwordHash}, update_time=now() where id=#{id}")
    int updatePassword(@Param("id") Long id, @Param("passwordHash") String passwordHash);

    @Update("update sys_user set credit_score=#{creditScore}, update_time=now() where id=#{id}")
    int updateCreditScore(@Param("id") Long id, @Param("creditScore") Integer creditScore);

    @Update("update sys_user set status=#{status}, update_time=now() where id=#{id}")
    int updateStatus(@Param("id") Long id, @Param("status") String status);

    @Select("""
            <script>
            select * from sys_user
            <where>
              <if test="keyword!=null and keyword!=''">
                and (username like concat('%',#{keyword},'%')
                  or phone like concat('%',#{keyword},'%')
                  or nickname like concat('%',#{keyword},'%'))
              </if>
            </where>
            order by id desc
            </script>
            """)
    List<User> list(@Param("keyword") String keyword);

    @Select("select count(*) from sys_user")
    long countAll();

    @Select("""
            select date(last_login_time) as day, count(*) as cnt
            from sys_user
            where last_login_time is not null
              and last_login_time >= date_sub(curdate(), interval 6 day)
            group by date(last_login_time)
            order by day asc
            """)
    List<Map<String, Object>> listActiveLast7Days();
}
