import request, { toPageData } from '@/utils/request'

// 追溯明细接口：erp_qm_trace_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmTraceItemList(params) {
  return request({
    url: '/api/demo/erp_qm_trace_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmTraceItem(params) {
  return request({
    url: '/api/demo/erp_qm_trace_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmTraceItemDetail(id) {
  return request({
    url: `/api/demo/erp_qm_trace_item/${id}`,
    method: 'get'
  })
}
export function createErpQmTraceItem(data) {
  return request({
    url: '/api/demo/erp_qm_trace_item',
    method: 'post',
    data
  })
}
export function updateErpQmTraceItem(id, data) {
  return request({
    url: '/api/demo/erp_qm_trace_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmTraceItem(id) {
  return request({
    url: `/api/demo/erp_qm_trace_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
