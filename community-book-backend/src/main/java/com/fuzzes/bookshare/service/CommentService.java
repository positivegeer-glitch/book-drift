
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.common.BizException;
import com.fuzzes.bookshare.common.ErrorCode;
import com.fuzzes.bookshare.mapper.BookMapper;
import com.fuzzes.bookshare.mapper.CommentMapper;
import com.fuzzes.bookshare.model.dto.CommentAddReq;
import com.fuzzes.bookshare.model.entity.Book;
import com.fuzzes.bookshare.model.entity.BookComment;
import com.fuzzes.bookshare.model.entity.User;
import com.fuzzes.bookshare.model.vo.CommentVO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CommentService {

    private final CommentMapper commentMapper;
    private final BookMapper bookMapper;
    private final UserService userService;

    public void add(CommentAddReq req) {
        User me = userService.current();
        Book b = bookMapper.findById(req.getBookId());
        if (b == null) throw BizException.of(ErrorCode.NOT_FOUND, "图书不存在");

        BookComment c = new BookComment();
        c.setBookId(req.getBookId());
        c.setUserId(me.getId());
        c.setRating(req.getRating());
        c.setContent(req.getContent());
        commentMapper.insert(c);
    }

    public List<CommentVO> list(Long bookId) {
        return commentMapper.listByBook(bookId);
    }
}
