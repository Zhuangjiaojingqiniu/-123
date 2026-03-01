package com.venue.model.dto.repair;

import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 * 设施报修查询参数
 *
 * @author lucky
 */

@ApiModel(value = "设施报修查询参数")
@Data
public class RepairQueryDto {

    @ApiModelProperty(value = "设施ID")
    private Integer deviceId;

    @ApiModelProperty(value = "报修状态")
    private Integer status;

}
