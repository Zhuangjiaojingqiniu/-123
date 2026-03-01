package com.venue.model.dto.venueBooking;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 * 场馆预约查询参数
 *
 * @author wb
 * @since 2024-07-18
 */

@ApiModel(value = "场馆预约查询参数")
@Data
public class BookingQueryDTO {

    @ApiModelProperty(value = "用户ID")
    private Integer userId;

    @ApiModelProperty(value = "场馆ID")
    private Integer venueId;

    @ApiModelProperty(value = "预约日期")
    private String bookingDate;

    @ApiModelProperty(value = "预约状态")
    private Integer bookingStatus;

    @ApiModelProperty(value = "预约时段")
    private String timeSlot;

}
