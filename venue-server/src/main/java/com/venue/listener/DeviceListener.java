package com.venue.listener;

import cn.hutool.core.bean.BeanUtil;
import com.venue.core.common.base.BaseListener;
import com.venue.mapper.DeviceMapper;
import com.venue.model.entity.Device;
import com.venue.model.vo.device.DeviceEEVO;
import lombok.extern.slf4j.Slf4j;


/**
 * 设施导入数据监听器
 *
 * @author lucky
 */
@Slf4j
public class DeviceListener extends BaseListener<DeviceEEVO, DeviceMapper> {
    public DeviceListener(DeviceMapper mapper) {
        super(mapper);
    }

    @Override
    protected void saveData() {
        log.info("{} >> {}条数据，开始存储数据库！", this.getClass().getSimpleName(), cachedDataList.size());
        cachedDataList.forEach(item -> {
            Device device = BeanUtil.copyProperties(item, Device.class, "id");
            // TODO 根据场馆名称查询场馆ID
            device.setVenueId(1);
            mapper.insert(device);
        });
    }
}
