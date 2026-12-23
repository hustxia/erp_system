import request, { toPageData } from '@/utils/request'

// 流程历史接口：erp_oa_flow_history（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaFlowHistoryList(params) {
  return request({
    url: '/api/demo/erp_oa_flow_history/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaFlowHistory(params) {
  return request({
    url: '/api/demo/erp_oa_flow_history/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaFlowHistoryDetail(id) {
  return request({
    url: `/api/demo/erp_oa_flow_history/${id}`,
    method: 'get'
  })
}
export function createErpOaFlowHistory(data) {
  return request({
    url: '/api/demo/erp_oa_flow_history',
    method: 'post',
    data
  })
}
export function updateErpOaFlowHistory(id, data) {
  return request({
    url: '/api/demo/erp_oa_flow_history',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaFlowHistory(id) {
  return request({
    url: `/api/demo/erp_oa_flow_history/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
