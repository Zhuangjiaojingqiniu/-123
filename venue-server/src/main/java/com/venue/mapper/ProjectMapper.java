package com.venue.mapper;

import com.venue.model.dto.project.ProjectQueryDto;
import com.venue.model.entity.Project;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.venue.model.vo.project.ProjectVO;

import java.util.List;

/**
 * @Entity com.springboot.model.pojo.Project
 */
public interface ProjectMapper extends BaseMapper<Project> {

    List<ProjectVO> getAll(ProjectQueryDto projectQueryDto);
}




