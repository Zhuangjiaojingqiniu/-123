<template>
  <div class="app-container">
    <!--条件搜索表单-->
    <el-row>
      <el-form :inline="true">
        <el-form-item>
          <el-input v-model="searchObj.name" placeholder="场馆名称" />
        </el-form-item>
        <el-form-item>
          <el-select v-model="searchObj.status" placeholder="场馆状态" clearable @change="getAll()">
            <el-option v-for="item in venueStatusOptions" :key="item.value" :label="item.text" :value="item.value" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-input v-model="searchObj.addr" placeholder="场馆地点" />
        </el-form-item>
        <el-form-item>
          <el-select v-model="searchObj.type" placeholder="场馆类型" clearable @change="getAll()">
            <el-option v-for="(item, index) in venueTypeOptions" :key="index" :value="item" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" @click="getAll()">查询</el-button>
          <el-button icon="el-icon-refresh" @click="reset()">清空</el-button>
        </el-form-item>
      </el-form>
    </el-row>

    <el-row>
      <el-button v-if="hasRoles(1)" type="primary" icon="el-icon-plus" @click="openEdit(null)">新增</el-button>
      <el-button v-if="hasRoles(1)" type="danger" icon="el-icon-delete" :disabled="ids.length < 1" @click="batchDelete">
        批量删除
      </el-button>
      <el-button v-if="hasRoles(1, 2)" type="primary" icon="el-icon-download" @click="exportData">批量导出</el-button>
      <el-button v-if="hasRoles(1)" type="primary" icon="el-icon-upload2" @click="openImport">批量导入</el-button>
    </el-row>

    <el-row>
      <el-table
        :data="page.list"
        :border="false"
        v-loading="loading"
        element-loading-text="正在努力加载数据中..."
        stripe
        style="width: 100%; margin: 15px 0"
        @selection-change="handleSelectionChange"
      >
        <el-table-column type="selection" width="55" fixed="left" />
        <el-table-column type="index" width="80" label="序号" fixed="left" />
        <el-table-column prop="venueName" label="场馆名称" fixed="left" min-width="120" show-overflow-tooltip />
        <el-table-column prop="venueType" label="场馆类型" min-width="100" show-overflow-tooltip />
        <el-table-column prop="venueAddr" label="场馆地点" min-width="100" show-overflow-tooltip />
        <el-table-column prop="venueSeat" label="名额数" min-width="90" show-overflow-tooltip sortable />
        <el-table-column prop="venueStatus" label="场馆状态" min-width="100">
          <template v-slot="scope">
            <el-tag v-if="scope.row.venueStatus == 0" type="success" effect="plain">可预约</el-tag>
            <el-tag v-if="scope.row.venueStatus == 1" type="info" effect="plain">维护中</el-tag>
            <el-tag v-if="scope.row.venueStatus == 2" effect="plain">使用中</el-tag>
            <el-tag v-if="scope.row.venueStatus == 3" type="warning" effect="plain">待检中</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="createAt" label="创建人" show-overflow-tooltip />
        <el-table-column prop="createTime" label="创建时间" min-width="120" show-overflow-tooltip sortable />
        <el-table-column prop="updateAt" label="最后修改人" min-width="100" show-overflow-tooltip />
        <el-table-column prop="updateTime" label="最后修改时间" min-width="140" show-overflow-tooltip sortable />

        <!-- 操作 -->
        <el-table-column label="操作" width="200" align="center" fixed="right">
          <template slot-scope="scope">
            <el-link v-if="hasRoles(1)" type="primary" icon="el-icon-edit" @click="openEdit(scope.row.id)"
              >编辑
            </el-link>
            <el-divider v-if="hasRoles(1)" direction="vertical" />
            <el-popconfirm title="确定删除吗？" @confirm="remove(scope.row.id)">
              <template #reference>
                <el-link type="danger" v-if="hasRoles(1)" icon="el-icon-remove" size="mini">删除</el-link>
              </template>
            </el-popconfirm>
            <el-divider v-if="hasRoles(1)" direction="vertical" />
            <el-link
              v-if="hasRoles(2, 3) && scope.row.venueStatus == 0"
              type="success"
              icon="el-icon-s-claim"
              @click="openBooking(scope.row)"
              >预约
            </el-link>
            <el-divider v-if="hasRoles(2, 3) && scope.row.venueStatus == 0" direction="vertical" />
            <el-link type="info" icon="el-icon-info" @click="openDetail(scope.row)">详情</el-link>
          </template>
        </el-table-column>
      </el-table>
    </el-row>

    <!-- 分页导航栏 -->
    <el-row>
      <el-pagination
        @current-change="getAll"
        @size-change="handleSizeChange"
        :current-page="pIndex"
        :page-size="pSize"
        :page-sizes="[3, 6, 9, 12, 15]"
        background
        layout="total, sizes, ->, prev, pager, next, jumper"
        :total="page.total"
      >
      </el-pagination>
    </el-row>

    <!-- 表单 -->
    <el-dialog :title="dialogTitle" :visible.sync="visible" @close="close('venueForm', 1)">
      <el-form ref="venueForm" :model="venue" :rules="rules" label-width="100px">
        <el-row :gutter="10">
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="ID" prop="id" :hidden="true">
              <el-input v-model="venue.id" disabled />
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆名称:" prop="venueName">
              <el-input v-model.trim="venue.venueName" placeholder="请输入场馆名称" />
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆类型:" prop="venueType">
              <el-select v-model="venue.venueType" style="width: 100%" placeholder="请选择类型">
                <el-option v-for="(item, index) in venueTypeOptions" :key="index" :value="item" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="创建年份:" prop="venueCreateYear">
              <div class="block">
                <el-date-picker
                  v-model="venue.venueCreateYear"
                  style="width: 100%"
                  type="year"
                  :default-value="venue.venueCreateYear"
                  placeholder="请选择年份"
                />
              </div>
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="面积(㎡):" prop="venueArea">
              <el-input-number
                v-model.number="venue.venueArea"
                placeholder="面积大小"
                :min="1"
                :step="2"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆地点:" prop="venueAddr">
              <el-input v-model.trim="venue.venueAddr" placeholder="请输入场馆地点" />
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="名额数:" prop="venueSeat">
              <el-input-number
                v-model.number="venue.venueSeat"
                placeholder="名额数"
                :min="1"
                :max="50"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆状态:" prop="venueStatus">
              <el-select v-model="venue.venueStatus" style="width: 100%">
                <el-option
                  v-for="item in venueStatusOptions"
                  :key="item.value"
                  :value="item.value"
                  :label="item.text"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="close('venueForm', 1)">取 消</el-button>
        <el-button @click="resetForm">重 置</el-button>
        <el-button type="primary" @click="save('venueForm')">确 定</el-button>
      </div>
    </el-dialog>

    <el-dialog title="场馆详情" :visible.sync="detailVisible" @close="close(null, 2)">
      <el-form label-width="120px">
        <el-row :gutter="10">
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆名称:">
              {{ venue.venueName }}
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆类型:">
              {{ venue.venueType }}
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆创建年份:"> {{ venue.venueCreateYear }} 年</el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆面积:"> {{ venue.venueArea }} ㎡</el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆地点:">
              {{ venue.venueAddr }}
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆名额数:"> {{ venue.venueSeat }} 个</el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="场馆状态:">
              <el-tag
                v-for="item in venueStatusOptions"
                :key="item.value"
                :type="item.type"
                v-if="venue.venueStatus == item.value"
                >{{ item.text }}</el-tag
              >
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="创建人:">
              {{ venue.createAt }}
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="创建时间:">
              {{ venue.createTime }}
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="最后修改人:">
              {{ venue.updateAt }}
            </el-form-item>
          </el-col>
          <el-col :xs="24" :sm="24" :md="24" :lg="12" :xl="8">
            <el-form-item label="最后修改时间:">
              {{ venue.updateTime }}
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="close(null, 2)">关 闭</el-button>
      </div>
    </el-dialog>

    <!-- 场馆预约 -->
    <el-dialog title="场馆预约" :visible.sync="bookingVisible" @close="close('venueBookingForm', 3)" width="764px">
      <el-form ref="venueBookingForm" :model="venueBooking" label-width="100px" :rules="bookingRules">
        <el-row :gutter="10">
          <el-col :span="24">
            <el-form-item label="预约日期" prop="bookingDate">
              <div v-if="!bookingRuleData || bookingRuleData.length === 0">无预约信息</div>
              <el-tabs v-else v-model="venueBooking.bookingDate" type="card">
                <el-tab-pane
                  v-for="(item, index) in bookingRuleData"
                  :key="index"
                  :name="item.date"
                  :disabled="item.status === -1"
                  :label="item.date"
                >
                  <template #label>
                    <div style="text-align: center; margin: 0">
                      <div>
                        {{ item.date }}
                      </div>
                      <div style="margin: 0">
                        {{ item.dayOfWeek }}
                      </div>
                    </div>
                  </template>
                  <div>
                    <el-tag v-if="item.status === -1" type="danger"> 不可预约 </el-tag>
                    <el-tag v-else-if="item.status === 0" type="success">
                      全天可预约 (剩余{{ item.availableNumber }}个名额)
                    </el-tag>
                    <el-tag v-else-if="item.status === 1" type="warning">
                      上午可预约 (剩余{{ item.availableNumber }}个名额)
                    </el-tag>
                    <el-tag v-else-if="item.status === 2" type="warning">
                      下午可预约 (剩余{{ item.availableNumber }}个名额)
                    </el-tag>
                    <el-tag v-else-if="item.status === 3" type="warning">
                      晚上可预约 (剩余{{ item.availableNumber }}个名额)
                    </el-tag>
                  </div>
                </el-tab-pane>
              </el-tabs>
            </el-form-item>
          </el-col>

          <el-col :xs="24" :sm="12">
            <el-form-item label="预约场馆" prop="venueId">
              <el-select v-model="venueBooking.venueId" style="width: 100%" placeholder="请选择场馆" disabled>
                <el-option v-for="item in page.list" :key="item.id" :label="item.venueName" :value="item.id" />
              </el-select>
            </el-form-item>
          </el-col>

          <el-col :xs="24" :sm="12">
            <el-form-item label="场馆类型" prop="venueType">
              <el-select v-model="venueBooking.venueType" style="width: 100%" placeholder="请选择类型" disabled>
                <el-option label="生物场馆" value="生物场馆" />
                <el-option label="计算机场馆" value="计算机场馆" />
                <el-option label="物理场馆" value="物理场馆" />
                <el-option label="医学场馆" value="医学场馆" />
                <el-option label="化学场馆" value="化学场馆" />
                <el-option label="工程场馆" value="工程场馆" />
              </el-select>
            </el-form-item>
          </el-col>

          <el-col :xs="24" :sm="12">
            <el-form-item label="可预约数">
              <el-tag v-if="bookingRuleData && venueBooking.bookingDate">
                {{ getAvailableNumber(venueBooking.bookingDate) }}/{{ getReservedNumber(venueBooking.bookingDate) }}
              </el-tag>
            </el-form-item>
          </el-col>

          <el-col :xs="24" :sm="12">
            <el-form-item label="预约时间段" prop="timeSlot" required>
              <el-select
                v-model="venueBooking.timeSlot"
                placeholder="请选择时间段"
                style="width: 100%"
                :disabled="!venueBooking.bookingDate"
              >
                <el-option
                  v-if="
                    getCurrentDateStatus(venueBooking.bookingDate) === 0 ||
                    getCurrentDateStatus(venueBooking.bookingDate) === 1
                  "
                  label="上午 08:00-12:00"
                  value="上午"
                />
                <el-option
                  v-if="
                    getCurrentDateStatus(venueBooking.bookingDate) === 0 ||
                    getCurrentDateStatus(venueBooking.bookingDate) === 2
                  "
                  label="下午 12:00-18:00"
                  value="下午"
                />
                <el-option
                  v-if="
                    getCurrentDateStatus(venueBooking.bookingDate) === 0 ||
                    getCurrentDateStatus(venueBooking.bookingDate) === 3
                  "
                  label="晚上 18:00-22:00"
                  value="晚上"
                />
              </el-select>
            </el-form-item>
          </el-col>

          <el-col :xs="24" :sm="12">
            <el-form-item label="预约人数" prop="bookingNum" required>
              <el-input-number
                v-model="venueBooking.bookingNum"
                :min="1"
                :max="getAvailableNumber(venueBooking.bookingDate)"
                :disabled="!venueBooking.bookingDate || !venueBooking.timeSlot"
                style="width: 100%"
                placeholder="请输入预约数量"
              />
            </el-form-item>
          </el-col>

          <el-col :span="24">
            <el-form-item label="预约说明" prop="description" :required="venueBooking.bookingCount > 1">
              <el-input
                v-model="venueBooking.description"
                :rows="3"
                type="textarea"
                placeholder="请输入预约说明"
                maxlength="255"
                show-word-limit
              />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>

      <div slot="footer" class="dialog-footer">
        <el-button @click="close('venueBookingForm', 3)">取 消</el-button>
        <el-button
          type="primary"
          @click="saveBooking('venueBookingForm')"
          :disabled="!venueBooking.bookingDate || !venueBooking.timeSlot || !venueBooking.bookingNum"
        >
          预 约
        </el-button>
      </div>
    </el-dialog>

    <el-dialog title="文件上传" :visible.sync="showUpload">
      <el-form label-position="right" label-width="170px">
        <el-form-item label="文件">
          <el-upload
            ref="uploadRef"
            :multiple="false"
            :on-success="onUploadSuccess"
            :action="uploadPath"
            :headers="uploadHeaders"
            name="file"
          >
            <el-button size="small" type="primary">点击上传</el-button>
            <div slot="tip" class="el-upload__tip">只能上传xlsx文件</div>
          </el-upload>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="showUpload = false">取消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
//引入api接口定义的js文件
import venueApi from '@/api/venue'
import venueBookingApi from '@/api/venue/booking'
import { exportDataExcel } from '@/utils/index'
import { getToken } from '@/utils/auth'

export default {
  data() {
    return {
      // 场馆类型
      venueTypeOptions: ['教学与科研类', '体育与健身类', '文化与活动类', '生活与服务类', '行政与公共类', '特殊类'],
      // 列表相关
      pIndex: 1, //当前页
      pSize: 6, //每页显示记录数
      searchObj: {}, //条件封装对象
      page: {},
      loading: false,
      ids: [],
      dialogTitle: '',
      showUpload: false,
      uploadPath: process.env.VUE_APP_BASE_API + '/file/upload',
      uploadHeaders: {
        token: getToken()
      },

      // 表单相关
      visible: false,
      venue: {
        id: undefined,
        venueName: '',
        venueType: '',
        venueCreateYear: '2020',
        venueArea: 0,
        venueAddr: '',
        venueSeat: 0,
        venueStatus: 0
      },
      venueStatusOptions: [
        { value: 0, text: '可预约', type: 'success' },
        { value: 1, text: '维护中', type: 'info' },
        { value: 2, text: '使用中' },
        { value: 3, text: '待检中', type: 'warning' }
      ],
      rules: {
        venueName: [{ required: true, message: '场馆名称不能为空', trigger: 'blur' }],
        venueType: [{ required: true, message: '场馆类型不能为空', trigger: 'change' }],
        venueCreateYear: [{ required: true, message: '场馆创建年份不能为空', trigger: 'blur' }],
        venueArea: [{ required: true, message: '场馆面积不能为空', trigger: 'blur' }],
        venueAddr: [{ required: true, message: '场馆地址不能为空', trigger: 'blur' }],
        venueSeat: [{ required: true, message: '场馆座位不能为空', trigger: 'blur' }]
      },

      // 详情
      detailVisible: false,

      // 场馆预约
      bookingRuleData: [],
      venueBooking: {
        venueId: undefined,
        bookingDate: '1',
        timeSlot: '',
        bookingNum: 1,
        description: ''
      },
      bookingVisible: false,
      bookingRules: {
        bookingNum: [{ required: true, message: '请输入预约人数', trigger: 'blur' }]
      }
    }
  },
  created() {
    this.getListvenue()
    this.getAll()
  },
  methods: {
    // 获取指定日期的剩余预约数
    getAvailableNumber(date) {
      if (!this.bookingRuleData || !date) return 0
      const rule = this.bookingRuleData.find((item) => item.date === date)
      return rule ? rule.availableNumber : 0
    },

    // 获取指定日期的总预约数
    getReservedNumber(date) {
      if (!this.bookingRuleData || !date) return 0
      const rule = this.bookingRuleData.find((item) => item.date === date)
      return rule ? rule.reservedNumber : 0
    },

    // 获取指定日期的预约状态
    getCurrentDateStatus(date) {
      if (!this.bookingRuleData || !date) return -1
      const rule = this.bookingRuleData.find((item) => item.date === date)
      return rule ? rule.status : -1
    },
    //场馆信息
    getAll(current = 1) {
      this.loading = true
      // 加载列表数据
      this.pIndex = current //添加当前页参数
      // axios异步获取远程数据（ajax），通过api
      venueApi
        .getPage(this.pIndex, this.pSize, this.searchObj)
        .then((response) => {
          this.page = response.data
        })
        .finally(() => {
          this.loading = false
        })
    },

    // 改变页码
    handleSizeChange(pageSize) {
      this.pSize = pageSize
      //重新调用数据加载方法 --> 方法中已经加入的查询参数
      this.getAll()
    },

    // 复选框选中
    handleSelectionChange(r) {
      // 得到选中的id
      this.ids = r.map((v) => v.id)
    },

    //删除场馆信息
    remove(id) {
      const loading = this.$loading({
        lock: true,
        text: '正在删除中...',
        spinner: 'el-icon-loading',
        background: 'rgba(0, 0, 0, 0.7)'
      })
      //确定执行then方法
      //调用接口
      venueApi
        .remove(id)
        .then((resp) => {
          //提示
          this.$message.success('删除成功!')
          //刷新页面
          this.getAll()
        })
        .finally(() => {
          loading.close()
        })
    },

    // 批量删除
    batchDelete() {
      if (this.ids.length > 0) {
        this.$confirm('此操作将永久删除场馆信息, 是否继续?', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(() => {
          const loading = this.$loading({
            lock: true,
            text: '正在删除中...',
            spinner: 'el-icon-loading',
            background: 'rgba(0, 0, 0, 0.7)'
          })
          // 调用接口
          venueApi
            .batchRemove(this.ids)
            .then((resp) => {
              // 提示
              this.$message.success('删除成功!')
              // 刷新页面
              this.getAll()
            })
            .finally(() => {
              loading.close()
            })
        })
      } else {
        this.$message.warning('请至少选择一条数据')
      }
    },

    // 清空
    reset() {
      this.searchObj = {}
      this.getAll()
    },

    // 打开表单
    openEdit(id) {
      this.dialogTitle = '新增场馆'
      if (id != null) {
        this.dialogTitle = '编辑场馆'
        this.getById(id)
      }
      this.visible = true
    },

    // 查询所有场馆
    getListvenue() {
      venueApi.getList().then((res) => {
        this.venue = res.data
      })
    },

    // 根据Id查询
    getById(id) {
      venueApi.getById(id).then((res) => {
        this.venue = res.data
        this.venue.venueMajor1 = this.venue.venueMajor.split(',')
      })
    },

    // 关闭表单
    close(form, type) {
      switch (type) {
        case 1:
          this.visible = false
          break
        case 2:
          this.detailVisible = false
          break
        case 3:
          this.bookingVisible = false
          break
      }

      if (form) {
        this.$refs[form].resetFields()
      }
    },

    // 重置表单
    resetForm() {
      if (this.venue.id) {
        this.getById(this.venue.id)
      }
      this.$refs['venueForm'].resetFields()
    },

    // 保存
    save(form) {
      this.$refs[form].validate((valid) => {
        if (valid) {
          const apiCall = this.venue.id ? venueApi.update(this.venue) : venueApi.save(this.venue)

          apiCall.then((res) => {
            this.$message.success('操作成功')
            this.close(form, 1)
            this.getAll()
          })
        }
      })
    },

    // 导出
    async exportData() {
      try {
        const res = await venueApi.exportData()
        exportDataExcel(res)
        this.$message.success('文件导出成功')
      } catch (error) {
        console.log('🚀 ~ venueApi.exportData ~ error:', error)
        this.$message.error('文件导出失败')
      }
    },

    // 获取场馆预约规则
    getBookingRule() {
      venueBookingApi.getBookingRule(this.venueBooking).then((resp) => {
        this.bookingRuleData = resp.data
      })
    },

    // 打开场馆预约表单
    openBooking(r) {
      this.bookingVisible = true
      this.venueBooking.venueId = r.id
      this.venueBooking.venueType = r.venueType

      this.getBookingRule()
    },

    // 预约场馆
    saveBooking(form) {
      this.$refs[form].validate((valid) => {
        if (valid) {
          venueBookingApi.save(this.venueBooking).then((res) => {
            this.$message.success('预约成功')
            this.close(form, 3)
          })
        }
      })
    },

    // 打开详情
    openDetail(row) {
      this.detailVisible = true
      this.venue = row
    },

    // 打开导入弹窗
    openImport() {
      this.showUpload = true
    },

    // 文件上传成功后调用导入方法
    onUploadSuccess(res, file) {
      venueApi.importData(res.data).then((res) => {
        this.$refs.uploadRef.clearFiles()
        this.showUpload = false
        this.$message.success(res.data)
        this.getAll()
      })
    }
  }
}
</script>

<style></style>
