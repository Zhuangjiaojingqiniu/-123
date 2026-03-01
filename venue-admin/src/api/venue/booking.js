import ApiClient from '../base-api'

//对应后台接口请求
const bookingApi = new ApiClient('/admin/booking')

// 审核
bookingApi.process = (data) => {
  return bookingApi.put('process', data)
}

// 获取预约规则
bookingApi.getBookingRule = (data) => {
  return bookingApi.post('bookingRule', data)
}
export default bookingApi
