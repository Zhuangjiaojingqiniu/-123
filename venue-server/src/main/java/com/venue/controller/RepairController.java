package com.venue.controller;

import com.github.pagehelper.PageInfo;
import com.venue.core.common.annotation.SysLog;
import com.venue.core.common.base.BaseController;
import com.venue.model.dto.repair.RepairQueryDto;
import com.venue.model.entity.DeviceRepair;
import com.venue.core.common.enums.OperationTypeEnum;
import com.venue.model.vo.repair.RepairVo;
import com.venue.core.common.result.Result;
import com.venue.service.RepairService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;

/**
 * 设施报修控制器
 *
 * @author lucky
 */

@Api(tags = "设施报修管理")
@RestController
@RequestMapping("/admin/repair")
public class RepairController extends BaseController<RepairService, DeviceRepair> {


    @ApiOperation(value = "分页查询所有设施报修信息", notes = "分页查询所有设施报修信息")
    @PostMapping("/page/{pIndex}/{pSize}")
    public Result<PageInfo<RepairVo>> getPage(
            @ApiParam(value = "当前页码", required = true, example = "1") @PathVariable Integer pIndex,
            @ApiParam(value = "每页显示数量", required = true, example = "10") @PathVariable Integer pSize,
            @RequestBody(required = false) RepairQueryDto repairQueryDto) {
        return Result.success(new PageInfo<>(baseService.getAll(pIndex, pSize, repairQueryDto)));
    }


    @ApiOperation(value = "导出设施报修信息", notes = "导出设施报修信息")
    @SysLog(type = OperationTypeEnum.EXPORT)
    @GetMapping("/exportData")
    public void exportData(HttpServletResponse response) {
        baseService.exportData(response);
    }

    @ApiOperation(value = "导入设施报修信息", notes = "导入设施报修信息")
    @SysLog(type = OperationTypeEnum.IMPORT)
    @PostMapping("/importData")
    public Result<Object> importData(@RequestParam("filePath") String filePath) {
        baseService.importData(filePath);
        return Result.success("导入成功");
    }
}
