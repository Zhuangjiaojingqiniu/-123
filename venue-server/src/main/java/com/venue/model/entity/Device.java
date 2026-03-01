package com.venue.model.entity;

import com.venue.core.common.base.BaseEntity;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.Date;

/**
 * 场馆设施实体类
 *
 * @author lucky
 */

@ApiModel(value = "场馆设施")
@Data
@EqualsAndHashCode(callSuper = true)
public class Device extends BaseEntity  {

    @ApiModelProperty(value = "设施名称")
    private String deviceName;

    @ApiModelProperty(value = "购买时间")
    private Date deviceDate;

    @ApiModelProperty(value = "设施价格")
    private Integer devicePrice;

    @ApiModelProperty(value = "保修时间")
    private String guarantee;

    @ApiModelProperty(value = "生产厂商")
    private String deviceFactory;

    @ApiModelProperty(value = "设施状态")
    private Integer deviceStatus;

    @ApiModelProperty(value = "场馆ID")
    private Integer venueId;

}