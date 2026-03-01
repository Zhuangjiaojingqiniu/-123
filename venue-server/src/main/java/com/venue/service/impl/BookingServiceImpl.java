package com.venue.service.impl;

import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.pagehelper.PageHelper;
import com.venue.mapper.BookingMapper;
import com.venue.model.dto.venueBooking.BookingProcessDTO;
import com.venue.model.dto.venueBooking.BookingQueryDTO;
import com.venue.model.entity.Booking;
import com.venue.model.entity.Open;
import com.venue.model.entity.Info;
import com.venue.model.vo.venueBooking.BookingEEVO;
import com.venue.model.vo.venueBooking.BookingRuleVO;
import com.venue.model.vo.venueBooking.BookingVO;
import com.venue.service.BookingService;
import com.venue.service.OpenService;
import com.venue.service.VenueService;
import com.venue.core.common.utils.CommonUtils;
import com.venue.core.common.utils.SecurityHolderUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.servlet.http.HttpServletResponse;
import java.time.DayOfWeek;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * 预约服务实现类
 *
 * @author lucky
 */
@Service
public class BookingServiceImpl extends ServiceImpl<BookingMapper, Booking>
        implements BookingService {

    @Autowired
    private VenueService venueService;
    @Autowired
    private OpenService openService;

    @Override
    public boolean save(Booking entity) {
        entity.setUserId(SecurityHolderUtils.getUserId());
        return super.save(entity);
    }

    @Override
    public List<BookingVO> getAll(Integer pIndex, Integer pSize, BookingQueryDTO bookingQueryDTO) {
        // 开启分页
        PageHelper.startPage(pIndex, pSize);

        // 管理员查询所有
        if (SecurityHolderUtils.isAdmin()) {
            bookingQueryDTO.setUserId(null);
        }else{
            bookingQueryDTO.setUserId(SecurityHolderUtils.getUserId());
        }

        return baseMapper.getAll(bookingQueryDTO);
    }

    @Override
    public void exportData(HttpServletResponse response) {
        CommonUtils.exportDataToExcel(response, "场馆预约记录", BookingEEVO.class, baseMapper.getAll(null));
    }

    @Override
    public Boolean process(BookingProcessDTO bookingProcessDTO) {
        Booking booking = new Booking();
        booking.setId(bookingProcessDTO.getId());
        booking.setBookingStatus(bookingProcessDTO.getBookingStatus());
        booking.setErrReason(bookingProcessDTO.getErrReason());

        return super.updateById(booking);
    }


    @Override
    public List<BookingRuleVO> getBookingRule(BookingQueryDTO bookingQueryDTO) {

        List<BookingRuleVO> bookingRuleVOList = new ArrayList<>();
        LocalDateTime now = LocalDateTime.now();

        Integer venueId = bookingQueryDTO.getVenueId();

        // 查询场馆名额数
        Info info = venueService.getById(venueId);
        Integer reservedNumber = info.getVenueSeat();

        // 查询场馆开放周期
        Open open = openService.getByvenueId(venueId);
        String openDate = open.getOpenDate();

        // 生成 14 天的预约规则
        for (int i = 0; i < 14; i++) {
            LocalDateTime date = now.plusDays(i);
            String dateStr = DateUtil.format(date, DatePattern.NORM_DATE_PATTERN);
            String dayOfWeek = getDayOfWeek(date);

            // 查询当天该场馆已预约的数量
            int bookingCount = baseMapper.selectBookingNum(venueId, DateUtil.format(date, DatePattern.NORM_DATE_PATTERN));

            // 计算剩余预约数
            int availableNumber = reservedNumber - bookingCount;

            // 判断预约状态
            Integer status = calculateBookingStatus(date, now, openDate);

            // 构建预约规则对象
            BookingRuleVO bookingRuleVO = new BookingRuleVO();
            bookingRuleVO.setDate(dateStr);
            bookingRuleVO.setDayOfWeek(dayOfWeek);
            bookingRuleVO.setReservedNumber(reservedNumber);
            bookingRuleVO.setAvailableNumber(availableNumber);
            bookingRuleVO.setStatus(status);

            bookingRuleVOList.add(bookingRuleVO);
        }


        return bookingRuleVOList;
    }


    /**
     * 计算预约状态
     *
     * @param date 日期
     * @param now  当前时间
     * @return 预约状态
     */
    private Integer calculateBookingStatus(LocalDateTime date, LocalDateTime now, String openDateStr) {
        // 如果是过期的日期
        if (date.isBefore(now)) {
            return -1;
        }

        Integer openDate = null;
        if (openDateStr != null) {
            openDate = Integer.parseInt(openDateStr.split("-")[1]);
        }

        // 如果是当天
        if (date.isEqual(now)) {

            // 不在场馆开放时间内，不可预约
            DayOfWeek dayOfWeek = date.getDayOfWeek();
            if (openDate != null) {
                if (dayOfWeek.getValue() >= openDate) {
                    return -1;
                }
            }

            int hour = now.getHour();
            if (hour >= 8 && hour < 12) {
                // 当天可以预约
                return 0;
            } else if (hour >= 12 && hour < 18) {
                // 上午不可预约
                return 1;
            } else if (hour >= 18 && hour < 22) {
                // 上午，下午不可预约
                return 2;
            } else {
                // 当天不可预约
                return -1;
            }
        }

        // 不在场馆开放时间内，不可预约
        int value = date.getDayOfWeek().getValue();
        if (openDate != null) {
            if (value >= openDate) {
                return -1;
            }
        }


        // 未来日期
        return 0;
    }

    /**
     * 根据日期获取星期几
     *
     * @param date 日期
     * @return 星期几
     */
    private String getDayOfWeek(LocalDateTime date) {
        String[] weekDays = {"周日", "周一", "周二", "周三", "周四", "周五", "周六"};
        int dayOfWeek = date.getDayOfWeek().getValue() % 7;
        return weekDays[dayOfWeek];
    }
}




