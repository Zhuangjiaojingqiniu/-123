package com.venue.controller;

import com.github.pagehelper.PageInfo;
import com.venue.core.common.base.BaseController;
import com.venue.model.dto.person.PersonQueryDto;
import com.venue.model.entity.Person;
import com.venue.model.vo.person.PersonVo;
import com.venue.core.common.result.Result;
import com.venue.service.PersonService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import org.springframework.web.bind.annotation.*;

/**
 * 场馆人员控制器
 *
 * @author lucky
 */

@Api(tags = "场馆人员管理")
@RestController
@RequestMapping("/admin/person")
public class PersonController extends BaseController<PersonService, Person> {

    @ApiOperation(value = "分页查询所有场馆人员信息", notes = "分页查询所有场馆人员信息")
    @PostMapping("/page/{pIndex}/{pSize}")
    public Result<PageInfo<PersonVo>> page(
            @ApiParam(value = "当前页码", required = true, example = "1") @PathVariable Integer pIndex,
            @ApiParam(value = "每页显示数量", required = true, example = "10") @PathVariable Integer pSize,
            @RequestBody(required = false) PersonQueryDto personQueryDto) {
        return Result.success(new PageInfo<>(baseService.getAll(pIndex, pSize, personQueryDto)));
    }


}
