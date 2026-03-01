package com.venue.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.venue.model.dto.open.OpenQueryDto;
import com.venue.model.entity.Open;
import com.venue.model.vo.open.OpenVo;

import java.util.List;

/**
 * @Entity com.springboot.model.pojo.Open
 */
public interface OpenMapper extends BaseMapper<Open> {

    List<OpenVo> getAll(OpenQueryDto openQueryDto);

    int batchInsert(List<Open> list);
}




