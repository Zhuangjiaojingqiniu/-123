package com.venue.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.venue.model.entity.Info;

import java.util.List;

/**
 * @Entity com.springboot.model.pojo.Info
 */
public interface VenueMapper extends BaseMapper<Info> {

    List<Long> selectWeekCount();
}




