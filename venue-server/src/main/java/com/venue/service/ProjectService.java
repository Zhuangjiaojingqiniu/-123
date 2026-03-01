package com.venue.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.venue.model.dto.project.ProjectQueryDto;
import com.venue.model.entity.Project;
import com.venue.model.vo.project.ProjectVO;

import java.util.List;

/**
 *
 */
public interface ProjectService extends IService<Project> {

    List<ProjectVO> getAll(Integer pIndex, Integer pSize, ProjectQueryDto projectQueryDto);
}
