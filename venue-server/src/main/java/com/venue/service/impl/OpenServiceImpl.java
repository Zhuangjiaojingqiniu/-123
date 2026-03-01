package com.venue.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.pagehelper.PageHelper;
import com.venue.mapper.OpenMapper;
import com.venue.model.dto.open.OpenQueryDto;
import com.venue.model.entity.Open;
import com.venue.model.entity.Info;
import com.venue.model.vo.open.OpenVo;
import com.venue.service.OpenService;
import com.venue.service.VenueService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import java.util.List;
import java.util.stream.Collectors;

/**
 *
 */
@Slf4j
@Service
public class OpenServiceImpl extends ServiceImpl<OpenMapper, Open>
        implements OpenService {

    @Autowired
    private OpenMapper mapper;

    @Autowired
    private VenueService venueService;

    @Override
    public List<OpenVo> getAll(Integer pIndex, Integer pSize, OpenQueryDto openQueryDto) {
        PageHelper.startPage(pIndex, pSize);
        return mapper.getAll(openQueryDto);
    }

    @Override
    public Boolean resetOpen(Integer id) {
        Open open = new Open();
        open.setId(id);
        open.setOpenDate("1-5");
        open.setOpenTime("08:30-17:30");

        return updateById(open);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public Boolean sync() {
        log.info("开始同步场馆开放信息");
        // 查询所有场馆
        List<Info> venues = venueService.list();

        // 查询所有开放记录
        List<Open> opens = mapper.selectList(null);

        // 获取所有场馆ID
        List<Integer> venueIds = venues.stream().map(Info::getId).collect(Collectors.toList());

        // 提取需要删除开放信息
        List<Open> toDelete = opens.stream().filter(open -> !venueIds.contains(open.getVenueId())).collect(Collectors.toList());

        // 提取已存在的开放记录的场馆ID
        List<Integer> openvenueIds = opens.stream().map(Open::getVenueId).collect(Collectors.toList());

        // 提取需要添加的场馆
        List<Info> toAdd = venues.stream().filter(venue -> !openvenueIds.contains(venue.getId())).collect(Collectors.toList());

        // 为每个场馆创建开放信息
        List<Open> openAddList = toAdd.stream().map(venue -> {
            Open open = new Open();
            open.setVenueId(venue.getId());
            open.setName("管理员");
            open.setOpenDate("1-5");
            open.setOpenTime("08:30-17:30");
            open.setPhone("18888888888");
            open.setSex("保密");

            return open;
        }).collect(Collectors.toList());


        // 批量删除
        if (!CollectionUtils.isEmpty(toDelete)) {
            log.info("删除开放信息：{}条", toDelete.size());
            mapper.deleteBatchIds(toDelete);
        }

        // 批量插入
        if (!CollectionUtils.isEmpty(openAddList)) {
            log.info("添加开放信息：{}条", openAddList.size());
            mapper.batchInsert(openAddList);
        }

        log.info("同步场馆开放信息完成");

        return true;
    }

    @Override
    public Open getByvenueId(Integer venueId) {
        LambdaQueryWrapper<Open> lqw = new LambdaQueryWrapper<>();
        lqw.eq(Open::getVenueId, venueId);
        return getOne(lqw);
    }
}




