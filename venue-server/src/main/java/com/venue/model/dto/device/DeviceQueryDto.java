package com.venue.model.dto.device;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 * 设施查询参数
 *
 * @author lucky
 */
@ApiModel(value = "设施查询参数")
@Data
public class DeviceQueryDto {

    @ApiModelProperty(value = "设施名称")
    private String deviceName;

    @ApiModelProperty(value = "设施最低价格")
    private String minPrice;

    @ApiModelProperty(value = "设施最高价格")
    private String maxPrice;

    @ApiModelProperty(value = "设施状态")
    private Integer deviceStatus;

    @ApiModelProperty(value = "场馆ID")
    private Integer venueId;
}
