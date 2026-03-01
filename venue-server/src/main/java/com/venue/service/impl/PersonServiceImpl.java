package com.venue.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.pagehelper.PageHelper;
import com.venue.mapper.PersonMapper;
import com.venue.model.dto.person.PersonQueryDto;
import com.venue.model.entity.Person;
import com.venue.model.vo.person.PersonVo;
import com.venue.service.PersonService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 *
 */
@Service
public class PersonServiceImpl extends ServiceImpl<PersonMapper, Person>
    implements PersonService{

    @Autowired
    private PersonMapper mapper;

    @Override
    public List<PersonVo> getAll(Integer pIndex, Integer pSize, PersonQueryDto personQueryDto) {
        PageHelper.startPage(pIndex, pSize);
        return mapper.getAll(personQueryDto);
    }
}




