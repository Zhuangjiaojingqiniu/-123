package com.venue.service;

/**
 * @author wb
 * @since 2026-01-19
 */
public interface AiService {

    /**
     * 发送消息
     *
     * @param question 问题
     * @return SseEmitter
     */
    String send(String question);
}
