import request, { toPageData } from '@/utils/request'

// 离职登记接口：erp_hr_offboard（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrOffboardList(params) {
  return request({
    url: '/api/demo/erp_hr_offboard/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrOffboard(params) {
  return request({
    url: '/api/demo/erp_hr_offboard/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrOffboardDetail(id) {
  return request({
    url: `/api/demo/erp_hr_offboard/${id}`,
    method: 'get'
  })
}
export function createErpHrOffboard(data) {
  return request({
    url: '/api/demo/erp_hr_offboard',
    method: 'post',
    data
  })
}
export function updateErpHrOffboard(id, data) {
  return request({
    url: '/api/demo/erp_hr_offboard',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrOffboard(id) {
  return request({
    url: `/api/demo/erp_hr_offboard/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
