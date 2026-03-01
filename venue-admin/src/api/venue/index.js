import ApiClient from '../base-api'

//对应后台接口请求
const venueApi = new ApiClient('/admin/venue')

// 获取场馆总数
venueApi.getTotal = () => {
  return venueApi.get('total')
}

// 获取场馆空闲数
venueApi.getFreeTotal = () => {
  return venueApi.get('freeTotal')
}

// 获取场馆使用率
venueApi.getWeekCount = () => {
  return venueApi.get('getUseCount')
}

export default venueApi
