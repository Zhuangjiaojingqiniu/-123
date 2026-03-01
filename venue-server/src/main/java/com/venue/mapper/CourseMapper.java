package com.venue.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.venue.model.dto.course.CourseQueryDto;
import com.venue.model.entity.Course;
import com.venue.model.vo.course.CourseEEVO;
import com.venue.model.vo.course.CourseVo;

import java.util.List;

/**
 * @Entity com.springboot.model.pojo.Course
 */
public interface CourseMapper extends BaseMapper<Course> {

    List<CourseVo> getAll(CourseQueryDto courseQueryDto);


    List<CourseEEVO> getExportData();
}




