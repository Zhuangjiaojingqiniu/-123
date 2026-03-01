package com.venue.controller;

import com.github.pagehelper.PageInfo;
import com.venue.core.common.annotation.SysLog;
import com.venue.core.common.base.BaseController;
import com.venue.core.common.enums.OperationTypeEnum;
import com.venue.core.common.result.Result;
import com.venue.model.dto.venue.VenueQueryDTO;
import com.venue.model.entity.Info;
import com.venue.service.VenueService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;

/**
 * 场馆控制器
 *
 * @author lucky
 */

@Api(tags = "场馆管理")
@RestController
@RequestMapping("/admin/venue")
public class VenueController extends BaseController<VenueService, Info> {

    @ApiOperation(value = "分页查询所有信息", notes = "分页查询所有信息")
    @PostMapping("/page/{pIndex}/{pSize}")
    public Result<PageInfo<Info>> getPage(
            @ApiParam(value = "当前页码", required = true, example = "1") @PathVariable Integer pIndex,
            @ApiParam(value = "每页显示数量", required = true, example = "10") @PathVariable Integer pSize,
            @RequestBody(required = false) VenueQueryDTO venueQueryDTO) {

        return Result.success(baseService.getAll(pIndex, pSize, venueQueryDTO));
    }


    @ApiOperation(value = "导出场馆信息", notes = "导出场馆信息")
    @SysLog(type = OperationTypeEnum.EXPORT)
    @GetMapping("/exportData")
    public void exportData(HttpServletResponse response) {
        baseService.exportData(response);
    }

    @ApiOperation(value = "导入场馆信息", notes = "导入场馆信息")
    @SysLog(type = OperationTypeEnum.IMPORT)
    @PostMapping("/importData")
    public Result<Object> importData(@RequestParam("filePath") String filePath) {
        baseService.importData(filePath);
        return Result.success("导入成功");
    }


    @ApiOperation(value = "获取场馆总数", notes = "获取场馆总数")
    @GetMapping("total")
    public Result<?> getTotal(){
        return Result.success(baseService.getVenueTotal());
    }

    @ApiOperation(value = "获取空闲场馆总数", notes = "获取空闲场馆总数")
    @GetMapping("freeTotal")
    public Result<?> getFreeTotal(){
        return Result.success(baseService.getFreeTotal());
    }


    @ApiOperation(value ="获取场馆使用率", notes = "获取场馆使用率")
    @GetMapping("getUseCount")
    public Result<?> getUseCount(){
        return Result.success(baseService.getUseCount());
    }
}
