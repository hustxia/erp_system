import request, { toPageData } from '@/utils/request'

// 库存预警接口：erp_inv_alert（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvAlertList(params) {
  return request({
    url: '/api/demo/erp_inv_alert/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvAlert(params) {
  return request({
    url: '/api/demo/erp_inv_alert/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvAlertDetail(id) {
  return request({
    url: `/api/demo/erp_inv_alert/${id}`,
    method: 'get'
  })
}
export function createErpInvAlert(data) {
  return request({
    url: '/api/demo/erp_inv_alert',
    method: 'post',
    data
  })
}
export function updateErpInvAlert(id, data) {
  return request({
    url: '/api/demo/erp_inv_alert',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvAlert(id) {
  return request({
    url: `/api/demo/erp_inv_alert/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
