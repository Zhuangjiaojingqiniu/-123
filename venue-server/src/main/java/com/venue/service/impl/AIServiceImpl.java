package com.venue.service.impl;

import cn.hutool.core.util.StrUtil;
import cn.hutool.json.JSONUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.venue.core.common.constant.AIModelConstants;
import com.venue.core.common.utils.SecurityHolderUtils;
import com.venue.model.entity.ChatHistory;
import com.venue.service.AiService;
import com.venue.service.ChatHistoryService;
import lombok.extern.slf4j.Slf4j;
import okhttp3.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.util.*;
import java.util.concurrent.TimeUnit;

/**
 * AI 服务实现类
 *
 * @author lucky
 */
@Slf4j
@Service
public class AIServiceImpl implements AiService {

    private static final String USER_ROLE = "user";
    private static final String ASSISTANT_ROLE = "assistant";
    private static final String ERROR_MESSAGE = "大模型调用异常（请检查配置是否正确或者稍后重试）";
    private static final String EMPTY_RESPONSE = "响应数据为空";

    @Autowired
    private ChatHistoryService chatHistoryService;

    private final OkHttpClient client;

    public AIServiceImpl() {
        this.client = new OkHttpClient.Builder()
                .connectTimeout(10, TimeUnit.SECONDS)
                .readTimeout(60, TimeUnit.SECONDS)
                .writeTimeout(30, TimeUnit.SECONDS)
                .connectionPool(new ConnectionPool(20, 5, TimeUnit.MINUTES)) // 连接池
                .retryOnConnectionFailure(true)
                .build();
    }

    @Override
    public String send(String question) {
        Integer userId = SecurityHolderUtils.getUserId();

        // 保存用户消息
        ChatHistory chatHistory = new ChatHistory();
        chatHistory.setUserId(userId);
        chatHistory.setContent(question);
        chatHistory.setSenderType(1);
        chatHistoryService.save(chatHistory);

        // 获取历史消息
        LambdaQueryWrapper<ChatHistory> lqw = new LambdaQueryWrapper<>();
        lqw.eq(ChatHistory::getUserId, userId);
        lqw.orderByDesc(ChatHistory::getCreateTime);
        lqw.last("LIMIT 6");
        List<ChatHistory> messageList = chatHistoryService.list(lqw);
        List<Map<String, String>> historyMessages = buildHistory(messageList);

        // 构造请求体
        Map<String, Object> requestBody = buildRequestBody(question, historyMessages);

        // 发送请求并获取响应
        String responseContent = callAiApi(requestBody);

        // 存储AI响应消息
        if (StrUtil.isBlank(responseContent)) {
            responseContent = ERROR_MESSAGE;
        }

        ChatHistory aiResponse = new ChatHistory();
        aiResponse.setUserId(userId);
        aiResponse.setSenderType(2);
        aiResponse.setContent(responseContent);
        chatHistoryService.save(aiResponse);

        return responseContent;
    }

    /**
     * 调用AI API获取响应
     */
    private String callAiApi(Map<String, Object> requestBody) {
        try {
            Request request = new Request.Builder()
                    .url(AIModelConstants.API_URL)
                    .addHeader("Authorization", "Bearer " + AIModelConstants.API_KEY)
                    .post(RequestBody.create(MediaType.get("application/json"), JSONUtil.toJsonStr(requestBody)))
                    .build();

            try (Response response = client.newCall(request).execute()) {
                if (!response.isSuccessful()) {
                    log.error("AI API request failed: {} - {}", response.code(), response.message());
                    return ERROR_MESSAGE;
                }

                ResponseBody responseBody = response.body();
                if (responseBody == null) {
                    return EMPTY_RESPONSE;
                }

                // 解析响应内容
                String responseText = responseBody.string();
                log.info("AI API response: {}", responseText);

                try {
                    Map<String, Object> responseMap = JSONUtil.toBean(responseText, Map.class);
                    if (responseMap.containsKey("choices")) {
                        List<Map<String, Object>> choices = (List<Map<String, Object>>) responseMap.get("choices");
                        if (choices != null && !choices.isEmpty()) {
                            Map<String, Object> firstChoice = choices.get(0);
                            if (firstChoice.containsKey("message")) {
                                Map<String, String> message = (Map<String, String>) firstChoice.get("message");
                                return message.get("content");
                            }
                        }
                    }
                } catch (Exception e) {
                    log.error("Failed to parse AI response", e);
                    return ERROR_MESSAGE;
                }

                return responseText;
            }
        } catch (IOException e) {
            log.error("Failed to call AI API", e);
            return ERROR_MESSAGE;
        }
    }

    private Map<String, Object> buildRequestBody(String question, List<Map<String, String>> historyMessages) {
        Map<String, Object> requestBody = new HashMap<>();
        requestBody.put("model", AIModelConstants.MODEL);

        List<Map<String, String>> messages = new ArrayList<>();

        // 系统提示词放在最前面
        Map<String, String> systemMap = new HashMap<>();
        systemMap.put("role", "system");
        systemMap.put("content", "你是一个校园场馆预约系统的智能助手，专门回答关于场馆预约、设施使用等问题，回复要简洁明了，不超过100字。");
        messages.add(systemMap);

        // 添加历史对话
        if (!historyMessages.isEmpty()) {
            messages.addAll(historyMessages);
        }

        // 用户对话
        Map<String, String> promptMap = new HashMap<>();
        promptMap.put("role", USER_ROLE);
        promptMap.put("content", question);
        messages.add(promptMap);

        requestBody.put("messages", messages);
        requestBody.put("stream", false);

        Map<String, String> thinkingMap = new HashMap<>();
        thinkingMap.put("type", "disabled");

        requestBody.put("thinking", thinkingMap);
        return requestBody;
    }

    /**
     * 构建历史消息
     *
     * @param historyMessages 历史消息
     * @return 构建后的历史消息
     */
    private List<Map<String, String>> buildHistory(List<ChatHistory> historyMessages) {
        List<Map<String, String>> messages = new ArrayList<>();

        for (ChatHistory message : historyMessages) {
            Map<String, String> messageMap = new HashMap<>();
            messageMap.put("role", message.getSenderType() == 1 ? USER_ROLE : ASSISTANT_ROLE);
            messageMap.put("content", message.getContent());
            messages.add(messageMap);
        }

        return messages;
    }
}
