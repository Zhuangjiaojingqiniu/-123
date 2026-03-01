package com.venue.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.venue.model.dto.device.DeviceQueryDto;
import com.venue.model.entity.Device;
import com.venue.model.vo.device.DeviceVo;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 *
 */
public interface DeviceService extends IService<Device> {
    List<DeviceVo> getAll(Integer pIndex, Integer pSize, DeviceQueryDto deviceQueryDto);

    void exportData(HttpServletResponse response);

    void importData(String filePath);

    Long getTotal();

    Long getRepairTotal();

    List<Long> getRepairCount();
}
