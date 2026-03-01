package com.venue.listener;


import cn.hutool.core.bean.BeanUtil;
import com.venue.core.common.base.BaseListener;
import com.venue.mapper.CourseMapper;
import com.venue.model.entity.Course;
import com.venue.model.vo.course.CourseEEVO;
import lombok.extern.slf4j.Slf4j;

/**
 * 课程导入数据监听器
 *
 * @author lucky
 */
@Slf4j
public class CourseListener extends BaseListener<CourseEEVO, CourseMapper> {

    public CourseListener(CourseMapper mapper) {
        super(mapper);
    }

    @Override
    protected void saveData() {
        log.info("{} >> {}条数据，开始存储数据库！", this.getClass().getSimpleName(), cachedDataList.size());
        cachedDataList.forEach(item -> {
            Course course = BeanUtil.copyProperties(item, Course.class, "id");
            // TODO 根据场馆名称查询场馆ID
            course.setVenueId(1);
            mapper.insert(course);
        });
    }
}
