package com.venue.mapper;

import com.venue.model.dto.repair.RepairQueryDto;
import com.venue.model.entity.DeviceRepair;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.venue.model.vo.repair.RepairVo;

import java.util.List;

/**
* @author lucky
* @description 针对表【device_repair(设施报修表)】的数据库操作Mapper
* @createDate 2024-04-21 16:40:53
*/
public interface RepairMapper extends BaseMapper<DeviceRepair> {

    List<RepairVo> getAll(RepairQueryDto repairQueryDto);
}




