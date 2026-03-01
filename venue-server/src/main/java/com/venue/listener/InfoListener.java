package com.venue.listener;

import cn.hutool.core.bean.BeanUtil;
import com.venue.core.common.base.BaseListener;
import com.venue.mapper.VenueMapper;
import com.venue.model.entity.Info;
import com.venue.model.vo.venue.VenueEEVO;
import lombok.extern.slf4j.Slf4j;

/**
 * 场馆导入数据监听器
 *
 * @author lucky
 */
@Slf4j
public class InfoListener extends BaseListener<VenueEEVO, VenueMapper> {


    public InfoListener(VenueMapper mapper) {
        super(mapper);
    }

    @Override
    protected void saveData() {
        log.info("{} >> {}条数据，开始存储数据库！", this.getClass().getSimpleName(), cachedDataList.size());
        cachedDataList.forEach(item -> {
            Info info = BeanUtil.copyProperties(item, Info.class, "id");
            mapper.insert(info);
        });
    }
}
