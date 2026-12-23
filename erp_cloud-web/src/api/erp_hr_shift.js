import request, { toPageData } from '@/utils/request'

// 班次档案接口：erp_hr_shift（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrShiftList(params) {
  return request({
    url: '/api/demo/erp_hr_shift/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrShift(params) {
  return request({
    url: '/api/demo/erp_hr_shift/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrShiftDetail(id) {
  return request({
    url: `/api/demo/erp_hr_shift/${id}`,
    method: 'get'
  })
}
export function createErpHrShift(data) {
  return request({
    url: '/api/demo/erp_hr_shift',
    method: 'post',
    data
  })
}
export function updateErpHrShift(id, data) {
  return request({
    url: '/api/demo/erp_hr_shift',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrShift(id) {
  return request({
    url: `/api/demo/erp_hr_shift/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
