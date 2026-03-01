<template>
  <div class="dashboard-container">
    <el-row :gutter="5">
      <el-col :xs="24" :sm="24" :md="12" :lg="8" :xl="8">
        <el-card class="box-card" style="height: 140px; padding-top: 10px" shadow="hover">
          <div style="float: left">
            <el-image style="width: 80px; height: 80px" :src="avatar" :preview-src-list="srcList" />
          </div>
          <div style="padding-left: 100px">
            <p style="font-weight: bold">
              {{ initTime }}尊敬的
              <span v-if="hasRoles(1)">管理员</span>
              <span v-if="hasRoles(2)">教师</span>
              <span v-if="hasRoles(3)">学生</span>
              : {{ name }}
            </p>
            <p>愿您的每一天都充满创新与发现！</p>
          </div>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="24" :md="6" :lg="4" :xl="4">
        <el-card class="box-card statistics" shadow="hover">
          <div @click="$router.push('/venue')">
            <div class="left">
              <p class="count">{{ venueTotal }}</p>
              <p>场馆总数</p>
            </div>
            <div class="right">
              <i class="el-icon-office-building"></i>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="24" :md="6" :lg="4" :xl="4">
        <el-card class="box-card statistics" shadow="hover">
          <div @click="$router.push('/venue/index')">
            <div class="left">
              <p class="count">{{ venueFreeTotal }}</p>
              <p>场馆空闲数</p>
            </div>
            <div class="right">
              <i class="el-icon-office-building"></i>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="24" :md="6" :lg="4" :xl="4" v-if="hasRoles(1, 2)">
        <el-card class="box-card statistics" shadow="hover">
          <div @click="$router.push('/device')">
            <div class="left">
              <p class="count">{{ deviceTotal }}</p>
              <p>设施总数</p>
            </div>
            <div class="right">
              <i class="el-icon-monitor"></i>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="24" :md="6" :lg="4" :xl="4" v-if="hasRoles(1, 2)">
        <el-card class="box-card statistics" shadow="hover">
          <div @click="$router.push('/device/repair')">
            <div class="left">
              <p class="count">{{ deviceRepairTotal }}</p>
              <p>设施维修数</p>
            </div>
            <div class="right">
              <i class="el-icon-document-delete"></i>
            </div>
          </div>
        </el-card>
      </el-col>

      <el-col v-if="hasRoles(2, 3)">
        <el-card header="我的计划" style="margin-top: 10px" shadow="never">
          <el-calendar>
            <template slot="dateCell" slot-scope="{ date, data }">
              <span>{{ data.day.split('-').slice(1).join('-') }} </span>
              <template v-for="(item, index) in getPlan(data.day)">
                <div style="font-size: 14px; color: #909399; margin-top: 3px">
                  <div v-if="index < 2">
                    <span style="color: green">预约：</span>{{ item.venueName }}-{{ item.timeSlot }}
                  </div>
                  <div v-else-if="index === 2 && getPlan(data.day).length > 2">...</div>
                </div>
              </template>
            </template>
          </el-calendar>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="24" :md="24" :lg="8" :xl="8" v-if="hasRoles(1)">
        <el-card class="box-card" shadow="hover">
          <template #header>
            <span>
              预约消息 <el-tag type="danger" size="small" effect="plain">{{ bookingData.total }}</el-tag></span
            >
            <el-link style="float: right" type="primary" @click="navTo('/venue/booking')">前往处理</el-link>
          </template>
          <el-table :data="bookingData.list">
            <el-table-column prop="username" label="预约人" show-overflow-tooltip></el-table-column>
            <el-table-column prop="bookingNum" label="预约人数" show-overflow-tooltip></el-table-column>
            <el-table-column prop="createTime" label="预约时间" show-overflow-tooltip sortable></el-table-column>
            <el-table-column prop="venueName" label="预约场馆" show-overflow-tooltip></el-table-column>
          </el-table>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="24" :md="24" :lg="8" :xl="8" v-if="hasRoles(1)">
        <el-card class="box-card" shadow="hover">
          <template #header>
            <span>系统消息</span>
            <el-link style="float: right" type="primary" @click="navTo('/sys/log')">更多</el-link>
          </template>
          <el-timeline :reverse="false">
            <el-timeline-item
              v-for="(item, index) in activities"
              :type="item.loginState == 1 ? 'success' : 'danger'"
              :key="index"
              :timestamp="item.loginTime"
            >
              {{ item.username }} - {{ item.loginResult }} - {{ item.loginIp }}
            </el-timeline-item>
          </el-timeline>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="24" :md="24" :lg="8" :xl="8" v-if="hasRoles(1)">
        <el-card header="快捷导航" class="box-card" shadow="hover">
          <div class="box-container">
            <el-card v-for="item in navList" :key="item.title" shadow="hover" class="icon-title-box">
              <div @click="navTo(item.path)">
                <i :class="item.icon" :style="item.style" />
                <h2 class="title">{{ item.title }}</h2>
              </div>
            </el-card>
          </div>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="12" v-if="hasRoles(1, 2)">
        <el-card class="box-card" shadow="hover">
          <div ref="lineChart" style="width: 100%; height: 380px"></div>
        </el-card>
      </el-col>

      <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="12" v-if="hasRoles(1, 2)">
        <el-card class="box-card" shadow="hover">
          <div ref="barChart" style="width: 100%; height: 380px"></div>
        </el-card>
      </el-col>
    </el-row>

    <ChatBot />
  </div>
</template>

<script>
import { mapGetters } from 'vuex'
import * as echarts from 'echarts'
import deviceApi from '@/api/device'
import venueApi from '@/api/venue'
import { initTime } from '@/utils/index'
import logApi from '@/api/sys/login-log'
import bookingApi from '@/api/venue/booking'
import ChatBot from '@/components/ChatBot'

export default {
  name: 'Dashboard',
  components: {
    ChatBot
  },
  computed: {
    ...mapGetters(['name', 'avatar', 'roleId'])
  },
  data() {
    return {
      initTime: initTime(),
      venueTotal: 388,
      venueFreeTotal: 268,
      deviceTotal: 299,
      deviceRepairTotal: 168,

      srcList: [
        'https://img0.baidu.com/it/u=2123036823,827931345&fm=253&fmt=auto&app=120&f=JPEG?w=889&h=500',
        'https://img0.baidu.com/it/u=3429084431,3824519370&fm=253&fmt=auto&app=138&f=JPEG?w=889&h=500'
      ],
      navList: [
        { icon: 'el-icon-setting', title: '系统管理', path: '/sys', style: { color: '#67C23A' } },
        { icon: 'el-icon-s-tools', title: '场馆管理', path: '/venue', style: { color: '#F56C6C' } },
        { icon: 'el-icon-document', title: '课程管理', path: '/course', style: { color: '#323232' } },
        { icon: 'el-icon-s-platform', title: '设施管理', path: '/device', style: { color: '#764755' } }
      ],
      activities: [],

      venueData: [],
      deviceRepairData: [],

      bookingData: []
    }
  },
  mounted() {
    if (this.roleId != 3) {
      deviceApi.getRepairCount().then((res) => {
        this.initBarChart(res.data)
      })

      venueApi.getWeekCount().then((res) => {
        this.initLineChart(res.data)
      })

      window.addEventListener('resize', this.handleResize)

      this.getSystemMsg()

      this.getBookingProcess(1, 60)
    }

    this.getStatistic()

    this.getBookingProcess(1, 100, null)
  },
  beforeDestroy() {
    if (this.lineChart) {
      this.lineChart.dispose()
      this.lineChart = null
    }
    if (this.barChart) {
      this.barChart.dispose()
      this.barChart = null
    }
  },
  methods: {
    // 获取日程计划
    getPlan(day) {
      // 确保 bookingData.list 存在且为数组
      if (!this.bookingData || !Array.isArray(this.bookingData.list)) {
        return ''
      }

      // 查找所有匹配日期的预约记录
      return this.bookingData.list.filter((item) => item.bookingDate === day)
    },
    // 获取预约信息
    getBookingProcess(pIndex, pSize, bookingStatus) {
      bookingApi.getPage(pIndex, pSize, { bookingStatus }).then((res) => {
        this.bookingData = res.data
      })
    },
    // 获取系统消息
    getSystemMsg() {
      logApi.getPage(1, 6, {}).then((res) => {
        this.activities = res.data.list
      })
    },
    // 获取统计数据
    getStatistic() {
      venueApi.getTotal().then((res) => {
        this.venueTotal = res.data
      })

      venueApi.getFreeTotal().then((res) => {
        this.venueFreeTotal = res.data
      })

      if (this.roleId != 3) {
        deviceApi.getTotal().then((res) => {
          this.deviceTotal = res.data
        })

        deviceApi.getRepairTotal().then((res) => {
          this.deviceRepairTotal = res.data
        })
      }
    },
    // 页面跳转
    navTo(path) {
      this.$router.push(path)
    },

    initLineChart(data) {
      this.lineChart = echarts.init(this.$refs.lineChart)
      const lineOptions = {
        title: {
          text: '近一周场馆预约率'
        },
        tooltip: {
          trigger: 'axis'
        },
        grid: {
          left: '1%',
          right: '4%',
          bottom: '3%',
          containLabel: true
        },
        toolbox: {
          show: true,
          feature: {
            dataZoom: {
              yAxisIndex: 'none'
            },
            dataView: { readOnly: false },
            magicType: { type: ['bar', 'line'] },
            restore: {},
            saveAsImage: {}
          }
        },
        xAxis: {
          type: 'category',
          boundaryGap: false,
          data: ['周一', '周二', '周三', '周四', '周五', '周六', '周日']
        },
        yAxis: {},
        series: [
          {
            name: '预约数',
            type: 'line',
            data: data
          }
        ]
      }
      this.lineChart.setOption(lineOptions)
    },
    initBarChart(data) {
      this.barChart = echarts.init(this.$refs.barChart)
      const barOptions = {
        title: {
          text: '近一周设施报修率'
        },
        tooltip: {
          trigger: 'axis'
        },
        grid: {
          left: '1%',
          right: '4%',
          bottom: '3%',
          containLabel: true
        },
        toolbox: {
          show: true,
          feature: {
            dataZoom: {
              yAxisIndex: 'none'
            },
            dataView: { readOnly: false },
            magicType: { type: ['line', 'bar'] },
            restore: {},
            saveAsImage: {}
          }
        },
        xAxis: {
          type: 'category',
          data: ['周一', '周二', '周三', '周四', '周五', '周六', '周日']
        },
        yAxis: {},
        series: [
          {
            name: '报修数',
            type: 'bar',
            data: data
          }
        ]
      }
      this.barChart.setOption(barOptions)
    },
    // 调整图表大小
    handleResize() {
      if (this.lineChart) {
        this.lineChart.resize()
      }

      if (this.barChart) {
        this.barChart.resize()
      }
    }
  }
}
</script>

<style lang="scss" scoped>
.dashboard {
  &-container {
    margin: 0 10px;
  }
  &-text {
    font-size: 30px;
    line-height: 46px;
  }
}

.box-container {
  display: flex;
  flex-direction: row; /* 设置为横向排列 */
  padding: 0; /* 移除外边距 */
  margin: 0; /* 移除外边距 */
  cursor: pointer;
}

.icon-title-box {
  width: 140px;
  margin: 5px;
  height: 80px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  border: 1px solid #cbced1; /* 边框 */
}

.icon-title-box i {
  padding-left: 10px;
  font-size: 24px; /* 图标大小 */
}

.title {
  margin-top: 5px; /* 图标和标题之间的间距 */
  font-size: 10px; /* 标题字体大小 */
}

.box-card {
  margin-top: 10px;
  height: 420px;
  cursor: pointer;

  .right {
    line-height: 90px;
    font-size: 36px; /* 图标大小 */
    color: #409eff; /* 图标颜色 */
    float: right;
  }

  .left {
    text-align: center;
    float: left;

    .count {
      font-size: 18px; /* 字体大小 */
      font-weight: bold; /* 字体加粗 */
      color: #333; /* 字体颜色 */
    }
  }
}

.statistics {
  height: 140px;
}
</style>
