package com.venue.controller;

import com.venue.core.common.result.Result;
import com.venue.service.AiService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * @author wb
 * @since 2026-01-19
 */

@Api(tags = "AI对话管理")
@Slf4j
@RestController
@RequestMapping("/ai")
public class AIController {

    @Autowired
    private AiService aiService;

    @ApiOperation(value = "发送消息")
    @RequestMapping(value = "/send")
    public Result<String> streamChat(@RequestParam("question") String question) {
        return Result.success(aiService.send(question));
    }
}