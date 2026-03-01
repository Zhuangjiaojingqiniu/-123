package com.venue.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.pagehelper.PageHelper;
import com.venue.listener.DeviceListener;
import com.venue.mapper.DeviceMapper;
import com.venue.model.dto.device.DeviceQueryDto;
import com.venue.model.entity.Device;
import com.venue.core.common.enums.DeviceStatusEnum;
import com.venue.model.vo.device.DeviceEEVO;
import com.venue.model.vo.device.DeviceVo;
import com.venue.service.DeviceService;
import com.venue.core.common.utils.CommonUtils;
import org.springframework.stereotype.Service;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 *
 */
@Service
public class DeviceServiceImpl extends ServiceImpl<DeviceMapper, Device>
    implements DeviceService{

    @Override
    public List<DeviceVo> getAll(Integer pIndex, Integer pSize, DeviceQueryDto deviceQueryDto) {
        PageHelper.startPage(pIndex, pSize);
        return baseMapper.getAll(deviceQueryDto);
    }

    @Override
    public void exportData(HttpServletResponse response) {
        CommonUtils.exportDataToExcel(response, "场馆设施", DeviceEEVO.class, baseMapper.getExportData());
    }

    @Override
    public void importData(String filePath) {
        CommonUtils.importDataToExcel(filePath, DeviceEEVO.class, new DeviceListener(baseMapper));
    }

    @Override
    public Long getTotal() {
        return baseMapper.selectCount(null);
    }

    @Override
    public Long getRepairTotal() {
        LambdaQueryWrapper<Device> lqw = new LambdaQueryWrapper<>();
        lqw.eq(Device::getDeviceStatus, DeviceStatusEnum.USE.getCode());

        return baseMapper.selectCount(lqw);
    }

    @Override
    public List<Long> getRepairCount() {
        return baseMapper.getRepairCount();
    }
}




