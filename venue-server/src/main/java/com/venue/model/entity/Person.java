package com.venue.model.entity;

import com.venue.core.common.base.BaseEntity;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 场馆人员实体类
 *
 * @author lucky
 */
@ApiModel(value = "场馆人员信息")
@Data
@EqualsAndHashCode(callSuper = true)
public class Person extends BaseEntity {

    @ApiModelProperty(value = "姓名")
    private String name;

    @ApiModelProperty(value = "性别")
    private String sex;

    @ApiModelProperty(value = "年龄")
    private Integer age;

    @ApiModelProperty(value = "地址")
    private String address;

    @ApiModelProperty(value = "场馆id")
    private Integer venueId;

}