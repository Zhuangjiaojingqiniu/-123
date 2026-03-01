package com.venue.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.venue.model.dto.device.DeviceQueryDto;
import com.venue.model.entity.Device;
import com.venue.model.vo.device.DeviceEEVO;
import com.venue.model.vo.device.DeviceVo;

import java.util.List;

/**
 * @Entity com.springboot.model.pojo.Device
 */
public interface DeviceMapper extends BaseMapper<Device> {
    List<DeviceVo> getAll(DeviceQueryDto deviceQueryDto);

    List<DeviceEEVO> getExportData();

    List<Long> getRepairCount();
}




