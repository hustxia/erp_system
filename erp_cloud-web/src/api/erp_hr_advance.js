import request, { toPageData } from '@/utils/request'

// 员工借款接口：erp_hr_advance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrAdvanceList(params) {
  return request({
    url: '/api/demo/erp_hr_advance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrAdvance(params) {
  return request({
    url: '/api/demo/erp_hr_advance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrAdvanceDetail(id) {
  return request({
    url: `/api/demo/erp_hr_advance/${id}`,
    method: 'get'
  })
}
export function createErpHrAdvance(data) {
  return request({
    url: '/api/demo/erp_hr_advance',
    method: 'post',
    data
  })
}
export function updateErpHrAdvance(id, data) {
  return request({
    url: '/api/demo/erp_hr_advance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrAdvance(id) {
  return request({
    url: `/api/demo/erp_hr_advance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
