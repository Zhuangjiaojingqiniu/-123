package com.venue.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.pagehelper.PageHelper;
import com.venue.mapper.ProjectMapper;
import com.venue.model.dto.project.ProjectQueryDto;
import com.venue.model.entity.Project;
import com.venue.model.vo.project.ProjectVO;
import com.venue.service.ProjectService;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 *
 */
@Service
public class ProjectServiceImpl extends ServiceImpl<ProjectMapper, Project>
    implements ProjectService{

    @Override
    public List<ProjectVO> getAll(Integer pIndex, Integer pSize, ProjectQueryDto projectQueryDto) {
        PageHelper.startPage(pIndex, pSize);
        return baseMapper.getAll(projectQueryDto);
    }
}




