package com.venue.model.vo.open;

import com.venue.core.common.base.BaseVO;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 场馆开放视图参数
 *
 * @author lucky
 */

@ApiModel(value = "场馆开放视图对象")
@EqualsAndHashCode(callSuper = true)
@Data
public class OpenVo extends BaseVO {

    @ApiModelProperty(value = "场馆")
    private String venueName;

    @ApiModelProperty(value = "负责人")
    private String name;

    @ApiModelProperty(value = "性别")
    private String sex;

    @ApiModelProperty(value = "联系电话")
    private String phone;

    @ApiModelProperty(value = "开放周期")
    private String openDate;

    @ApiModelProperty(value = "开放时间")
    private String openTime;

}
