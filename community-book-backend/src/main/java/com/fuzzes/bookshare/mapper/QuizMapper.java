
package com.fuzzes.bookshare.mapper;

import com.fuzzes.bookshare.model.entity.QuizQuestion;
import com.fuzzes.bookshare.model.entity.QuizRecord;
import org.apache.ibatis.annotations.*;
import org.apache.ibatis.annotations.Select; // 确保

import java.util.List;

@Mapper
public interface QuizMapper {

    @Select("select * from quiz_question order by id desc")
    List<QuizQuestion> listAll();

//    @Select("select * from quiz_question order by rand() limit #{limit}")
//    List<QuizQuestion> random(@Param("limit") int limit);

    // 🔴 2. 新增：按类型随机抽取指定数量的题目
    @Select("select * from quiz_question where type = #{type} order by rand() limit #{limit}")
    List<QuizQuestion> randomByType(@Param("type") String type, @Param("limit") int limit);

    @Insert("""
            insert into quiz_question(type,question,option_a,option_b,option_c,option_d,answer,create_time)
            values(#{type},#{question},#{optionA},#{optionB},#{optionC},#{optionD},#{answer},now())
            """)
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(QuizQuestion q);

    @Delete("delete from quiz_question where id=#{id}")
    int delete(Long id);

    @Select("select * from quiz_question where id=#{id}")
    QuizQuestion findById(Long id);

    @Insert("""
            insert into quiz_record(user_id,session_id,question_id,answer_given,is_correct,create_time)
            values(#{userId},#{sessionId},#{questionId},#{answerGiven},#{isCorrect},now())
            """)
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insertRecord(QuizRecord r);

    // 在 QuizMapper.java 中添加
    @Select("SELECT count(*) FROM quiz_record WHERE session_id = #{sessionId}")
    int countBySessionId(String sessionId);

}
