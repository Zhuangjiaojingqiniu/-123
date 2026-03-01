package com.venue.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.venue.model.dto.person.PersonQueryDto;
import com.venue.model.entity.Person;
import com.venue.model.vo.person.PersonVo;

import java.util.List;

/**
 *
 */
public interface PersonService extends IService<Person> {
    List<PersonVo> getAll(Integer pIndex, Integer pSize, PersonQueryDto personQueryDto);

}
