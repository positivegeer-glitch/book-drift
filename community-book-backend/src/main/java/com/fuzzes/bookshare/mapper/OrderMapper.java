
package com.fuzzes.bookshare.mapper;

import com.fuzzes.bookshare.model.entity.BookOrder;
import com.fuzzes.bookshare.model.vo.OrderVO;
import com.fuzzes.bookshare.model.vo.PassportItemVO;
import org.apache.ibatis.annotations.*;

import java.time.LocalDateTime;
import java.util.List;

@Mapper
public interface OrderMapper {

    @Insert("""
            insert into book_order(book_id,mode,status,from_user_id,to_user_id,apply_time,borrow_days,create_time,update_time)
            values(#{bookId},#{mode},#{status},#{fromUserId},#{toUserId},now(),#{borrowDays},now(),now())
            """)
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(BookOrder o);

    @Select("select * from book_order where id=#{id}")
    BookOrder findById(Long id);

    @Select("""
            select count(*) from book_order
            where book_id=#{bookId} and status in ('APPLYING','WAIT_PICKUP','IN_PROGRESS','WAIT_RETURN')
            """)
    int countActiveByBook(Long bookId);

    @Select("""
            select count(*) from book_order
            where book_id=#{bookId} and to_user_id=#{userId} and status in ('APPLYING','WAIT_PICKUP','IN_PROGRESS','WAIT_RETURN')
            """)
    int countActiveByBookAndUser(@Param("bookId") Long bookId, @Param("userId") Long userId);

    @Update("""
            update book_order set status=#{status}, remark=#{remark}, update_time=now()
            where id=#{id}
            """)
    int updateStatus(@Param("id") Long id, @Param("status") String status, @Param("remark") String remark);

    @Update("""
            update book_order set
              status=#{status}, approve_time=#{approveTime}, pickup_code=#{pickupCode}, update_time=now()
            where id=#{id}
            """)
    int approve(@Param("id") Long id,
                @Param("status") String status,
                @Param("approveTime") LocalDateTime approveTime,
                @Param("pickupCode") String pickupCode);

    @Update("""
            update book_order set
              status=#{status}, pickup_time=#{pickupTime}, due_time=#{dueTime}, update_time=now()
            where id=#{id}
            """)
    int pickupSuccess(@Param("id") Long id,
                      @Param("status") String status,
                      @Param("pickupTime") LocalDateTime pickupTime,
                      @Param("dueTime") LocalDateTime dueTime);

    @Update("""
            update book_order set
              status=#{status}, return_apply_time=#{returnApplyTime}, return_code=#{returnCode}, update_time=now()
            where id=#{id}
            """)
    int applyReturn(@Param("id") Long id,
                    @Param("status") String status,
                    @Param("returnApplyTime") LocalDateTime returnApplyTime,
                    @Param("returnCode") String returnCode);

    @Update("""
            update book_order set
              status=#{status}, finish_time=#{finishTime}, update_time=now()
            where id=#{id}
            """)
    int finish(@Param("id") Long id,
               @Param("status") String status,
               @Param("finishTime") LocalDateTime finishTime);

    @Update("""
            update book_order set penalty_days=#{penaltyDays}, update_time=now()
            where id=#{id}
            """)
    int updatePenaltyDays(@Param("id") Long id, @Param("penaltyDays") Integer penaltyDays);

    @Select("select count(*) from book_order where pickup_code=#{code} and status='WAIT_PICKUP'")
    int existsPickupCode(String code);

    @Select("select count(*) from book_order where return_code=#{code} and status='WAIT_RETURN'")
    int existsReturnCode(String code);

    @Select("""
            select
              o.id,o.book_id as bookId,b.title as bookTitle,b.cover_url as bookCoverUrl,
              o.mode,o.status,
              o.from_user_id as fromUserId,fu.nickname as fromNickname,
              o.to_user_id as toUserId,tu.nickname as toNickname,
              o.borrow_days as borrowDays,o.pickup_code as pickupCode,o.return_code as returnCode,
              o.apply_time as applyTime,o.approve_time as approveTime,o.pickup_time as pickupTime,o.due_time as dueTime,
              o.return_apply_time as returnApplyTime,o.finish_time as finishTime,o.penalty_days as penaltyDays
            from book_order o
            left join book b on o.book_id=b.id
            left join sys_user fu on o.from_user_id=fu.id
            left join sys_user tu on o.to_user_id=tu.id
            where o.to_user_id=#{userId} or o.from_user_id=#{userId}
            order by o.id desc
            """)
    List<OrderVO> listMyOrders(Long userId);

    @Select("""
            <script>
            select
              o.id,o.book_id as bookId,b.title as bookTitle,b.cover_url as bookCoverUrl,
              o.mode,o.status,
              o.from_user_id as fromUserId,fu.nickname as fromNickname,
              o.to_user_id as toUserId,tu.nickname as toNickname,
              o.borrow_days as borrowDays,o.pickup_code as pickupCode,o.return_code as returnCode,
              o.apply_time as applyTime,o.approve_time as approveTime,o.pickup_time as pickupTime,o.due_time as dueTime,
              o.return_apply_time as returnApplyTime,o.finish_time as finishTime,o.penalty_days as penaltyDays
            from book_order o
            left join book b on o.book_id=b.id
            left join sys_user fu on o.from_user_id=fu.id
            left join sys_user tu on o.to_user_id=tu.id
            <where>
              <if test="keyword!=null and keyword!=''">
                and (b.title like concat('%',#{keyword},'%')
                  or fu.nickname like concat('%',#{keyword},'%')
                  or tu.nickname like concat('%',#{keyword},'%'))
              </if>
              <if test="status!=null and status!=''">
                and o.status=#{status}
              </if>
              <if test="mode!=null and mode!=''">
                and o.mode=#{mode}
              </if>
            </where>
            order by o.id desc
            </script>
            """)
    List<OrderVO> listAdmin(@Param("keyword") String keyword,
                            @Param("status") String status,
                            @Param("mode") String mode);

    @Select("select count(*) from book_order")
    long countAll();

    @Select("""
            select
              o.id as orderId, o.mode, o.from_user_id as fromUserId, fu.nickname as fromNickname,
              o.to_user_id as toUserId, tu.nickname as toNickname,
              o.pickup_time as pickupTime, o.finish_time as finishTime, o.status
            from book_order o
            left join sys_user fu on o.from_user_id=fu.id
            left join sys_user tu on o.to_user_id=tu.id
            where o.book_id=#{bookId} and o.pickup_time is not null
            order by o.pickup_time asc
            """)
    List<PassportItemVO> passport(Long bookId);

    @Select("select * from book_order where status='IN_PROGRESS' and due_time is not null")
    List<BookOrder> listInProgressWithDue();
}
