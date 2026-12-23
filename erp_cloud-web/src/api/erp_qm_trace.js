import request, { toPageData } from '@/utils/request'

// 质量追溯接口：erp_qm_trace（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmTraceList(params) {
  return request({
    url: '/api/demo/erp_qm_trace/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmTrace(params) {
  return request({
    url: '/api/demo/erp_qm_trace/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmTraceDetail(id) {
  return request({
    url: `/api/demo/erp_qm_trace/${id}`,
    method: 'get'
  })
}
export function createErpQmTrace(data) {
  return request({
    url: '/api/demo/erp_qm_trace',
    method: 'post',
    data
  })
}
export function updateErpQmTrace(id, data) {
  return request({
    url: '/api/demo/erp_qm_trace',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmTrace(id) {
  return request({
    url: `/api/demo/erp_qm_trace/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
