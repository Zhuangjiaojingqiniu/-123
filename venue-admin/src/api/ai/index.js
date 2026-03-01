import request from '@/utils/request'

/**
 * 发送消息
 */
export function send(question) {
  return request({
    url: '/ai/send',
    method: 'get',
    params: {
      question
    }
  })
}

export function getChatHistory() {
  return request({
    url: '/chat/history',
    method: 'get'
  })
}
