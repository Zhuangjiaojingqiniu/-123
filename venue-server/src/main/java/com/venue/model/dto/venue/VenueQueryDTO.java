package com.venue.model.dto.venue;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 * 场馆查询参数
 *
 * @author lucky
 */

@ApiModel(value = "场馆查询参数")
@Data
public class VenueQueryDTO {

    @ApiModelProperty(value = "场馆名称")
    private String name;

    @ApiModelProperty(value = "场馆类型")
    private String type;

    @ApiModelProperty(value = "场馆地址")
    private String addr;

    @ApiModelProperty(value = "场馆状态")
    private Integer status;
}
