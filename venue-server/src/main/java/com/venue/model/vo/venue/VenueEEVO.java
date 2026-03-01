package com.venue.model.vo.venue;

import com.alibaba.excel.annotation.ExcelProperty;
import com.alibaba.excel.annotation.write.style.ColumnWidth;
import com.alibaba.excel.annotation.write.style.ContentStyle;
import com.alibaba.excel.enums.poi.HorizontalAlignmentEnum;
import lombok.Data;

/**
 * 场馆导出视图对象
 *
 * @author lucky
 */
@ContentStyle(horizontalAlignment = HorizontalAlignmentEnum.CENTER)
@Data
public class VenueEEVO {

    @ExcelProperty(value = "编号", index = 0)
    private Integer id;

    @ExcelProperty(value = "场馆名称", index = 1)
    @ColumnWidth(25)
    private String venueName;

    @ExcelProperty(value = "场馆类型", index = 2)
    @ColumnWidth(20)
    private String venueType;

    @ExcelProperty(value = "场馆创建年份", index = 3)
    @ColumnWidth(20)
    private String venueCreateYear;

    @ExcelProperty(value = "场馆面积", index = 4)
    @ColumnWidth(15)
    private Integer venueArea;

    @ExcelProperty(value = "场馆地点", index = 5)
    @ColumnWidth(15)
    private String venueAddr;

    @ExcelProperty(value = "名额数", index = 6)
    @ColumnWidth(15)
    private Integer venueSeat;

    @ExcelProperty(value = "场馆名称", index = 8)
    @ColumnWidth(25)
    private String name;
}
