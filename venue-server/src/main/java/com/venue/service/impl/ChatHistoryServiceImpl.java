package com.venue.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.venue.model.entity.ChatHistory;
import com.venue.service.ChatHistoryService;
import com.venue.mapper.ChatHistoryMapper;
import org.springframework.stereotype.Service;

/**
* @author lucky
* @description 针对表【venue_chat_history(聊天记录表)】的数据库操作Service实现
* @createDate 2026-01-19 23:04:38
*/
@Service
public class ChatHistoryServiceImpl extends ServiceImpl<ChatHistoryMapper, ChatHistory>
    implements ChatHistoryService{

}




