package com.venue.controller;

import com.github.pagehelper.PageInfo;
import com.venue.core.common.annotation.SysLog;
import com.venue.core.common.base.BaseController;
import com.venue.model.dto.venueBooking.BookingProcessDTO;
import com.venue.model.dto.venueBooking.BookingQueryDTO;
import com.venue.model.entity.Booking;
import com.venue.core.common.enums.OperationTypeEnum;
import com.venue.model.vo.venueBooking.BookingVO;
import com.venue.core.common.result.Result;
import com.venue.service.BookingService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;

/**
 * 场馆预约控制器
 *
 * @author lucky
 */
@Api(tags = "场馆预约管理")
@RestController
@RequestMapping("/admin/booking")
public class BookingController extends BaseController<BookingService, Booking> {

    @ApiOperation(value = "分页查询所有场馆预约信息", notes = "分页查询所有场馆预约信息")
    @PostMapping("/page/{pIndex}/{pSize}")
    public Result<PageInfo<BookingVO>> getPage(@ApiParam(value = "当前页码", required = true, example = "1") @PathVariable Integer pIndex,
                                                  @ApiParam(value = "每页显示数量", required = true, example = "10") @PathVariable Integer pSize,
                                                  @RequestBody(required = false) BookingQueryDTO bookingQueryDTO) {
        return Result.success(new PageInfo<>(baseService.getAll(pIndex, pSize, bookingQueryDTO)));
    }

    @ApiOperation(value = "导出场馆预约信息", notes = "导出场馆预约信息")
    @SysLog(type = OperationTypeEnum.EXPORT)
    @GetMapping("/exportData")
    public void exportData(HttpServletResponse response) {
        baseService.exportData(response);
    }

    @ApiOperation(value = "场馆预约审核", notes = "场馆预约审核")
    @SysLog(type = OperationTypeEnum.UPDATE)
    @PutMapping("/process")
    public Result<Boolean> process(@RequestBody BookingProcessDTO bookingProcessDTO) {
        return baseService.process(bookingProcessDTO) ? Result.success() : Result.failure();
    }

    @ApiOperation(value = "获取场馆预约规则", notes = "获取场馆预约规则")
    @PostMapping("/bookingRule")
    public Result<?> getBookingCount(@RequestBody BookingQueryDTO bookingQueryDTO){
        return Result.success(baseService.getBookingRule(bookingQueryDTO));
    }

}
