package com.venue.model.entity;

import com.venue.core.common.base.BaseEntity;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 场馆实体类
 *
 * @author lucky
 */

@ApiModel(value = "场馆信息")
@Data
@EqualsAndHashCode(callSuper = true)
public class Info extends BaseEntity {

    @ApiModelProperty(value = "场馆名称")
    private String venueName;

    @ApiModelProperty(value = "场馆类型")
    private String venueType;

    @ApiModelProperty(value = "场馆创建年份")
    private String venueCreateYear;

    @ApiModelProperty(value = "场馆面积")
    private Integer venueArea;

    @ApiModelProperty(value = "场馆状态")
    private Integer venueStatus;

    @ApiModelProperty(value = "场馆地点")
    private String venueAddr;

    @ApiModelProperty(value = "场馆座位数")
    private Integer venueSeat;

    @ApiModelProperty(value = "场馆使用专业")
    private String venueMajor;
}