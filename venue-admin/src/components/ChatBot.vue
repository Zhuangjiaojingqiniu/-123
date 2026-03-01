<template>
  <div class="chatbot-container">
    <div class="chatbot-icon" @click="toggleChat">
      <i class="el-icon-chat-line-round"></i>
    </div>

    <transition name="slide-fade">
      <div
        v-show="showChat"
        class="chatbot-dialog"
        :style="{
          left: offsetLeft + 'px',
          top: offsetTop + 'px'
        }"
        @mousedown="startDrag"
      >
        <div class="chat-header">
          <span>{{ title }}</span>
          <i class="el-icon-close" @click="toggleChat"></i>
        </div>
        <div class="chat-messages" ref="chatMessages">
          <!-- 加载历史记录提示 -->
          <div v-if="loadingHistory" class="loading-history">
            <el-skeleton :rows="3" animated />
          </div>

          <div v-for="(msg, index) in messages" :key="msg.id" :class="['message', msg.sender]">
            <div class="message-content">
              <div v-if="msg.loading" class="loading-indicator"><i class="el-icon-loading"></i> 回答生成中...</div>
              <div v-else>{{ msg.content }}</div>
            </div>
            <div class="message-createTime">{{ msg.createTime }}</div>
          </div>
        </div>
        <div class="chat-input-area">
          <el-input
            v-model="inputMessage"
            :placeholder="placeholder"
            @keyup.enter.native="sendMessage"
            :disabled="sending"
            suffix-icon="el-icon-position"
          ></el-input>
          <el-button type="primary" @click="sendMessage" :loading="sending" icon="el-icon-s-promotion">
            <span v-if="!sending">发送</span>
            <span v-else>发送中</span>
          </el-button>
        </div>
      </div>
    </transition>
  </div>
</template>

<script>
import { getFormatDate } from '@/utils'
import { send, getChatHistory } from '@/api/ai/index'

export default {
  name: 'ChatBot',
  props: {
    title: {
      type: String,
      default: '校园场馆预约系统助手'
    },
    placeholder: {
      type: String,
      default: '请输入消息...'
    },
    initialMessages: {
      type: Array,
      default: () => []
    }
  },
  data() {
    return {
      showChat: false,
      inputMessage: '',
      messages: [],
      isDragging: false,
      dragStartX: 0,
      dragStartY: 0,
      offsetLeft: 0,
      offsetTop: 0,
      sending: false,
      loadingHistory: false,
      eventId: 0
    }
  },
  methods: {
    async toggleChat() {
      this.showChat = !this.showChat
      if (this.showChat) {
        // 如果是首次显示，设置默认位置并加载历史记录
        if (this.offsetLeft === 0 && this.offsetTop === 0) {
          this.offsetLeft = window.innerWidth - 400
          this.offsetTop = window.innerHeight - 600
        }

        // 如果消息为空，加载初始消息和历史记录
        if (this.messages.length === 0) {
          await this.loadInitialMessages()
        }

        this.$nextTick(() => {
          this.scrollToBottom()
        })
      }
    },

    async loadInitialMessages() {
      this.loadingHistory = true
      try {
        // 加载历史记录
        const response = await getChatHistory()
        if (response.data && response.data.length > 0) {
          this.messages = response.data.map((msg) => ({
            id: msg.id || Date.now() + '-' + Math.random(), // 确保每条消息有唯一ID
            content: msg.content,
            sender: msg.senderType === 1 ? 'user' : 'system',
            createTime: msg.createTime || getFormatDate(), // 保留原始创建时间
            loading: false
          }))
        } else {
          // 如果没有历史记录，显示欢迎消息
          this.messages = [
            {
              id: 'welcome-' + Date.now(),
              content: '您好！我是校园场馆预约系统助手，有什么可以帮助您的吗？',
              sender: 'system',
              createTime: getFormatDate(),
              loading: false
            }
          ]
        }
      } catch (error) {
        console.error('加载历史记录失败:', error)
        this.messages = [
          {
            id: 'error-' + Date.now(),
            content: '您好！我是校园场馆预约系统助手，有什么可以帮助您的吗？',
            sender: 'system',
            createTime: getFormatDate(),
            loading: false
          }
        ]
      } finally {
        this.loadingHistory = false
        this.$nextTick(() => {
          this.scrollToBottom()
        })
      }
    },

    async sendMessage() {
      if (!this.inputMessage.trim() || this.sending) return

      const userInput = this.inputMessage.trim()
      const userMessage = {
        id: 'user-' + Date.now(),
        content: userInput,
        sender: 'user',
        createTime: getFormatDate(),
        loading: false
      }

      this.messages.push(userMessage)
      this.inputMessage = ''
      this.$nextTick(() => {
        this.scrollToBottom()
      })

      // 添加AI回复占位符
      const aiMessage = {
        id: 'ai-' + Date.now(),
        content: '',
        sender: 'system',
        createTime: getFormatDate(),
        loading: true
      }
      this.messages.push(aiMessage)

      try {
        const response = await send(userInput)
        aiMessage.content = response.data
      } catch (error) {
        console.error('发送消息失败:', error)
        aiMessage.content = '很抱歉，AI服务暂时不可用，请稍后再试。'
      } finally {
        aiMessage.loading = false
        this.sending = false
        this.$nextTick(() => {
          this.scrollToBottom()
        })
      }
    },

    scrollToBottom() {
      if (this.$refs.chatMessages) {
        this.$refs.chatMessages.scrollTop = this.$refs.chatMessages.scrollHeight
      }
    },

    startDrag(event) {
      if (event.target.classList.contains('chat-header')) {
        this.isDragging = true
        this.dragStartX = event.clientX - this.offsetLeft
        this.dragStartY = event.clientY - this.offsetTop
        document.addEventListener('mousemove', this.onDrag)
        document.addEventListener('mouseup', this.stopDrag)
      }
    },

    onDrag(event) {
      if (this.isDragging) {
        let newLeft = event.clientX - this.dragStartX
        let newTop = event.clientY - this.dragStartY

        // 限制在屏幕范围内
        const maxWidth = window.innerWidth - 380 // 对话框宽度
        const maxHeight = window.innerHeight - 100 // 留出顶部空间

        newLeft = Math.max(0, Math.min(newLeft, maxWidth))
        newTop = Math.max(0, Math.min(newTop, maxHeight))

        this.offsetLeft = newLeft
        this.offsetTop = newTop
      }
    },

    stopDrag() {
      this.isDragging = false
      document.removeEventListener('mousemove', this.onDrag)
      document.removeEventListener('mouseup', this.stopDrag)
    }
  }
}
</script>

<style scoped>
.chatbot-container {
  position: fixed;
  bottom: 20px;
  right: 20px;
  z-index: 9999;
}

.chatbot-icon {
  width: 60px;
  height: 60px;
  background-color: #409eff;
  border-radius: 50%;
  display: flex;
  justify-content: center;
  align-items: center;
  color: white;
  font-size: 24px;
  cursor: pointer;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  transition: all 0.3s ease;
}

.chatbot-icon:hover {
  transform: scale(1.1);
  background-color: #2a78d3;
}

.chatbot-dialog {
  position: fixed;
  width: 380px;
  height: 500px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
  display: flex;
  flex-direction: column;
  overflow: hidden;
  cursor: move;
  z-index: 9999;
}

.chat-header {
  background: #409eff;
  color: white;
  padding: 12px 15px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  cursor: move;
}

.chat-header .el-icon-close {
  cursor: pointer;
  font-size: 18px;
}

.chat-messages {
  flex: 1;
  padding: 15px;
  overflow-y: auto;
  background: #f5f7fa;
  user-select: none;
}

.message {
  margin-bottom: 15px;
  max-width: 80%;
}

.message.system {
  align-self: flex-start;
}

.message.user {
  margin-left: auto;
}

.message-content {
  padding: 10px 15px;
  word-wrap: break-word;
}

.message.system .message-content {
  background: #e3f2fd;
  border-radius: 18px 18px 18px 4px;
  color: #333;
}

.message.user .message-content {
  background: #409eff;
  color: white;
  border-radius: 18px 18px 4px 18px;
}

.message-createTime {
  font-size: 12px;
  color: #909399;
  text-align: right;
  margin-top: 5px;
}

.chat-input-area {
  padding: 10px;
  background: white;
  display: flex;
  border-top: 1px solid #ebeef5;
}

.chat-input-area .el-input {
  margin-right: 10px;
}

.chat-input-area input {
  user-select: text;
}

.slide-fade-enter-active {
  transition: all 0.3s ease;
}
.slide-fade-leave-active {
  transition: all 0.2s cubic-bezier(1, 0.5, 0.8, 1);
}
.slide-fade-enter,
.slide-fade-leave-to {
  transform: translateX(20px);
  opacity: 0;
}

.loading-indicator {
  color: #909399;
  font-style: italic;
}

.loading-history {
  margin-bottom: 15px;
}
</style>
