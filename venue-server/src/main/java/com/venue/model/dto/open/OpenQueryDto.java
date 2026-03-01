package com.venue.model.dto.open;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 * 场馆开放信息查询参数
 *
 * @author lucky
 */

@ApiModel(value = "场馆开放信息查询参数")
@Data
public class OpenQueryDto {

    @ApiModelProperty(value = "场馆ID")
    private Integer venueId;

    @ApiModelProperty(value = "负责人名称")
    private String name;

    @ApiModelProperty(value = "负责人电话")
    private String phone;
}
