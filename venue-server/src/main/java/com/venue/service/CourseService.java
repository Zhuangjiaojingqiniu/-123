package com.venue.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.venue.model.dto.course.CourseQueryDto;
import com.venue.model.entity.Course;
import com.venue.model.vo.course.CourseVo;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 *
 */
public interface CourseService extends IService<Course> {

    List<CourseVo> getAll(Integer pIndex, Integer pSize, CourseQueryDto courseQueryDto);

    void exportData(HttpServletResponse response);

    void importData(String filePath);
}
