
package com.fuzzes.bookshare.service;

import com.fuzzes.bookshare.mapper.AnnouncementMapper;
import com.fuzzes.bookshare.mapper.CategoryMapper;
import com.fuzzes.bookshare.model.entity.Announcement;
import com.fuzzes.bookshare.model.entity.BookCategory;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class PublicService {

    private final CategoryMapper categoryMapper;
    private final AnnouncementMapper announcementMapper;

    public List<BookCategory> categories() {
        return categoryMapper.listAll();
    }

    public List<Announcement> announcements() {
        return announcementMapper.listEnabled();
    }
}
