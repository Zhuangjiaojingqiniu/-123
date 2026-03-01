package com.venue.mapper;

import com.venue.model.dto.venueBooking.BookingQueryDTO;
import com.venue.model.entity.Booking;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.venue.model.vo.venueBooking.BookingVO;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 场馆预约 Mapper 接口
 *
 * @author lucky
 */
public interface BookingMapper extends BaseMapper<Booking> {

    List<BookingVO> getAll(BookingQueryDTO bookingQueryDTO);

    int selectBookingNum(@Param("venueId") Integer venueId, @Param("bookingDate") String bookingDate);
}




