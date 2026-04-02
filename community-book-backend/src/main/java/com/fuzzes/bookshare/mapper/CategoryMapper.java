
package com.fuzzes.bookshare.mapper;

import com.fuzzes.bookshare.model.entity.BookCategory;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface CategoryMapper {

    @Select("select * from book_category order by sort asc, id asc")
    List<BookCategory> listAll();
}
