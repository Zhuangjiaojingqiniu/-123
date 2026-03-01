package com.venue.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.venue.model.dto.venueBooking.BookingProcessDTO;
import com.venue.model.dto.venueBooking.BookingQueryDTO;
import com.venue.model.entity.Booking;
import com.venue.model.vo.venueBooking.BookingRuleVO;
import com.venue.model.vo.venueBooking.BookingVO;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 场馆预约服务接口
 *
 * @author lucky
 */
public interface BookingService extends IService<Booking> {

    /**
     * 分页查询场馆预约信息
     *
     * @param pIndex             页码
     * @param pSize              每页数量
     * @param bookingQueryDTO 查询参数
     * @return 预约视图对象列表
     */
    List<BookingVO> getAll(Integer pIndex, Integer pSize, BookingQueryDTO bookingQueryDTO);

    /**
     * 导出场馆预约信息
     *
     * @param response 响应
     */
    void exportData(HttpServletResponse response);

    /**
     * 审核场馆预约信息
     *
     * @param bookingProcessDTO 审核参数
     * @return 是否成功
     */
    Boolean process(BookingProcessDTO bookingProcessDTO);

    /**
     * 获取场馆预约规则
     *
     * @param bookingQueryDTO 查询参数
     * @return 预约规则视图对象列表
     */
    List<BookingRuleVO> getBookingRule(BookingQueryDTO bookingQueryDTO);

}
