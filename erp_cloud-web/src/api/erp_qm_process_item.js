import request, { toPageData } from '@/utils/request'

// 制程明细接口：erp_qm_process_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmProcessItemList(params) {
  return request({
    url: '/api/demo/erp_qm_process_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmProcessItem(params) {
  return request({
    url: '/api/demo/erp_qm_process_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmProcessItemDetail(id) {
  return request({
    url: `/api/demo/erp_qm_process_item/${id}`,
    method: 'get'
  })
}
export function createErpQmProcessItem(data) {
  return request({
    url: '/api/demo/erp_qm_process_item',
    method: 'post',
    data
  })
}
export function updateErpQmProcessItem(id, data) {
  return request({
    url: '/api/demo/erp_qm_process_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmProcessItem(id) {
  return request({
    url: `/api/demo/erp_qm_process_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
