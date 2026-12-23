import request, { toPageData } from '@/utils/request'

// 应付确认接口：erp_ap_confirm（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApConfirmList(params) {
  return request({
    url: '/api/demo/erp_ap_confirm/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApConfirm(params) {
  return request({
    url: '/api/demo/erp_ap_confirm/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApConfirmDetail(id) {
  return request({
    url: `/api/demo/erp_ap_confirm/${id}`,
    method: 'get'
  })
}
export function createErpApConfirm(data) {
  return request({
    url: '/api/demo/erp_ap_confirm',
    method: 'post',
    data
  })
}
export function updateErpApConfirm(id, data) {
  return request({
    url: '/api/demo/erp_ap_confirm',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApConfirm(id) {
  return request({
    url: `/api/demo/erp_ap_confirm/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
