package com.venue.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.venue.model.dto.repair.RepairQueryDto;
import com.venue.model.entity.DeviceRepair;
import com.venue.model.vo.repair.RepairVo;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
* @author lucky
* @description 针对表【device_repair(设施报修表)】的数据库操作Service
* @createDate 2024-04-21 16:40:53
*/
public interface RepairService extends IService<DeviceRepair> {

    List<RepairVo> getAll(Integer pIndex, Integer pSize, RepairQueryDto repairQueryDto);

    void exportData(HttpServletResponse response);

    void importData(String filePath);
}
