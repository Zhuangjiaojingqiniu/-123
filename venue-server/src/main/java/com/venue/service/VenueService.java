package com.venue.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.github.pagehelper.PageInfo;
import com.venue.model.dto.venue.VenueQueryDTO;
import com.venue.model.entity.Info;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 *
 */
public interface VenueService extends IService<Info> {

    PageInfo<Info> getAll(Integer pIndex, Integer pSize, VenueQueryDTO venueQueryDTO);

    void exportData(HttpServletResponse response);

    void importData(String filePath);

    Long getVenueTotal();

    Long getFreeTotal();

    List<Long> getUseCount();
}
