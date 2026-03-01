package com.venue.controller;

import com.venue.core.common.result.Result;
import com.venue.service.ChatHistoryService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * @author wb
 * @since 2026-01-19
 */

@Api(tags = "对话历史管理")
@Slf4j
@RestController
@RequestMapping("/chat/history")
public class ChatHistoryController {

    @Autowired
    private ChatHistoryService chatHistoryService;


    @ApiOperation(value = "查询对话历史")
    @GetMapping()
    public Result<?> list(){
        return Result.success(chatHistoryService.list());
    }

}
