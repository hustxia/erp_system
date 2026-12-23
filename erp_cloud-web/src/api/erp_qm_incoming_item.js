import request, { toPageData } from '@/utils/request'

// 来料明细接口：erp_qm_incoming_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmIncomingItemList(params) {
  return request({
    url: '/api/demo/erp_qm_incoming_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmIncomingItem(params) {
  return request({
    url: '/api/demo/erp_qm_incoming_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmIncomingItemDetail(id) {
  return request({
    url: `/api/demo/erp_qm_incoming_item/${id}`,
    method: 'get'
  })
}
export function createErpQmIncomingItem(data) {
  return request({
    url: '/api/demo/erp_qm_incoming_item',
    method: 'post',
    data
  })
}
export function updateErpQmIncomingItem(id, data) {
  return request({
    url: '/api/demo/erp_qm_incoming_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmIncomingItem(id) {
  return request({
    url: `/api/demo/erp_qm_incoming_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
