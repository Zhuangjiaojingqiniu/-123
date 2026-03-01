package com.venue.model.entity;

import com.venue.core.common.base.BaseEntity;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.Date;

/**
 * 场馆课程实体类
 *
 * @author lucky
 */
@ApiModel(value = "场馆课程")
@Data
@EqualsAndHashCode(callSuper = true)
public class Course extends BaseEntity {

    @ApiModelProperty(value = "课程名")
    private String name;

    @ApiModelProperty(value = "任课教师")
    private String teacher;

    @ApiModelProperty(value = "上课时间")
    private Date upTime;

    @ApiModelProperty(value = "下课时间")
    private Date downTime;

    @ApiModelProperty(value = "场馆ID")
    private Integer venueId;

}