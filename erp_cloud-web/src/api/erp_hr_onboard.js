import request, { toPageData } from '@/utils/request'

// 入职登记接口：erp_hr_onboard（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrOnboardList(params) {
  return request({
    url: '/api/demo/erp_hr_onboard/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrOnboard(params) {
  return request({
    url: '/api/demo/erp_hr_onboard/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrOnboardDetail(id) {
  return request({
    url: `/api/demo/erp_hr_onboard/${id}`,
    method: 'get'
  })
}
export function createErpHrOnboard(data) {
  return request({
    url: '/api/demo/erp_hr_onboard',
    method: 'post',
    data
  })
}
export function updateErpHrOnboard(id, data) {
  return request({
    url: '/api/demo/erp_hr_onboard',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrOnboard(id) {
  return request({
    url: `/api/demo/erp_hr_onboard/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
