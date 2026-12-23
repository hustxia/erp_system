import request, { toPageData } from '@/utils/request'

// 计划预警接口：erp_mrp_alert（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpAlertList(params) {
  return request({
    url: '/api/demo/erp_mrp_alert/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpAlert(params) {
  return request({
    url: '/api/demo/erp_mrp_alert/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpAlertDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_alert/${id}`,
    method: 'get'
  })
}
export function createErpMrpAlert(data) {
  return request({
    url: '/api/demo/erp_mrp_alert',
    method: 'post',
    data
  })
}
export function updateErpMrpAlert(id, data) {
  return request({
    url: '/api/demo/erp_mrp_alert',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpAlert(id) {
  return request({
    url: `/api/demo/erp_mrp_alert/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
