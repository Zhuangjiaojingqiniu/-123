package com.venue.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.venue.model.dto.person.PersonQueryDto;
import com.venue.model.entity.Person;
import com.venue.model.vo.person.PersonVo;

import java.util.List;

/**
 * @Entity com.springboot.model.pojo.Person
 */
public interface PersonMapper extends BaseMapper<Person> {
    List<PersonVo> getAll(PersonQueryDto personQueryDto);

}




