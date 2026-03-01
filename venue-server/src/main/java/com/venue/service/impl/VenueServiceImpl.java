package com.venue.service.impl;

import cn.hutool.core.util.ObjectUtil;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import com.venue.core.common.utils.CommonUtils;
import com.venue.listener.InfoListener;
import com.venue.mapper.VenueMapper;
import com.venue.model.dto.venue.VenueQueryDTO;
import com.venue.model.entity.Open;
import com.venue.model.entity.Info;
import com.venue.model.vo.venue.VenueEEVO;
import com.venue.service.OpenService;
import com.venue.service.VenueService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 *
 */
@Service
public class VenueServiceImpl extends ServiceImpl<VenueMapper, Info>
    implements VenueService {

    @Autowired
    private OpenService openService;

    /**
     * 空闲状态
     */
    private static final Integer FREE_STATE = 0;

    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean save(Info entity) {
         super.save(entity);

        Open open = new Open();
        open.setVenueId(entity.getId());
        open.setOpenDate("1-5");
        open.setOpenTime("9:00-10:00");
        open.setSex("保密");
        open.setName("系统管理员");
        open.setPhone("18888888888");

        openService.save(open);

        return true;
    }

    @Override
    public PageInfo<Info> getAll(Integer pIndex, Integer pSize, VenueQueryDTO venueQueryDTO) {
        // 开启分页
        PageHelper.startPage(pIndex, pSize);

        String name = venueQueryDTO.getName();
        String type = venueQueryDTO.getType();
        String addr = venueQueryDTO.getAddr();
        Integer status = venueQueryDTO.getStatus();

        LambdaQueryWrapper<Info> lqw = new LambdaQueryWrapper<>();
        lqw.like(StrUtil.isNotBlank(name), Info::getVenueName, name)
                .eq(StrUtil.isNotBlank(type), Info::getVenueType, type)
                .like(StrUtil.isNotBlank(addr), Info::getVenueAddr, addr)
                .eq(ObjectUtil.isNotEmpty(status), Info::getVenueStatus, status);

        lqw.orderByDesc(Info::getUpdateTime);

        return new PageInfo<>(baseMapper.selectList(lqw));
    }

    @Override
    public void exportData(HttpServletResponse response) {
        CommonUtils.exportDataToExcel(response, "场馆信息", VenueEEVO.class, baseMapper.selectList(null));
    }

    @Override
    public void importData(String filePath) {
        CommonUtils.importDataToExcel(filePath, VenueEEVO.class, new InfoListener(baseMapper));
    }

    @Override
    public Long getVenueTotal() {
        return baseMapper.selectCount(null);
    }

    @Override
    public Long getFreeTotal() {

        LambdaQueryWrapper<Info> lqw = new LambdaQueryWrapper<>();
        lqw.eq(Info::getVenueStatus, FREE_STATE);

        return baseMapper.selectCount(lqw);
    }

    @Override
    public List<Long> getUseCount() {
        return baseMapper.selectWeekCount();
    }

}




