import request, { toPageData } from '@/utils/request'

// 奖金发放接口：erp_hr_bonus（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrBonusList(params) {
  return request({
    url: '/api/demo/erp_hr_bonus/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrBonus(params) {
  return request({
    url: '/api/demo/erp_hr_bonus/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrBonusDetail(id) {
  return request({
    url: `/api/demo/erp_hr_bonus/${id}`,
    method: 'get'
  })
}
export function createErpHrBonus(data) {
  return request({
    url: '/api/demo/erp_hr_bonus',
    method: 'post',
    data
  })
}
export function updateErpHrBonus(id, data) {
  return request({
    url: '/api/demo/erp_hr_bonus',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrBonus(id) {
  return request({
    url: `/api/demo/erp_hr_bonus/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
