import request, { toPageData } from '@/utils/request'

// 工单取消接口：erp_wo_cancel（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoCancelList(params) {
  return request({
    url: '/api/demo/erp_wo_cancel/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoCancel(params) {
  return request({
    url: '/api/demo/erp_wo_cancel/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoCancelDetail(id) {
  return request({
    url: `/api/demo/erp_wo_cancel/${id}`,
    method: 'get'
  })
}
export function createErpWoCancel(data) {
  return request({
    url: '/api/demo/erp_wo_cancel',
    method: 'post',
    data
  })
}
export function updateErpWoCancel(id, data) {
  return request({
    url: '/api/demo/erp_wo_cancel',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoCancel(id) {
  return request({
    url: `/api/demo/erp_wo_cancel/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
