import request, { toPageData } from '@/utils/request'

// 奖惩记录接口：erp_hr_reward（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrRewardList(params) {
  return request({
    url: '/api/demo/erp_hr_reward/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrReward(params) {
  return request({
    url: '/api/demo/erp_hr_reward/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrRewardDetail(id) {
  return request({
    url: `/api/demo/erp_hr_reward/${id}`,
    method: 'get'
  })
}
export function createErpHrReward(data) {
  return request({
    url: '/api/demo/erp_hr_reward',
    method: 'post',
    data
  })
}
export function updateErpHrReward(id, data) {
  return request({
    url: '/api/demo/erp_hr_reward',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrReward(id) {
  return request({
    url: `/api/demo/erp_hr_reward/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
