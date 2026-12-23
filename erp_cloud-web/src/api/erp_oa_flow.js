import request, { toPageData } from '@/utils/request'

// 流程定义接口：erp_oa_flow（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaFlowList(params) {
  return request({
    url: '/api/demo/erp_oa_flow/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaFlow(params) {
  return request({
    url: '/api/demo/erp_oa_flow/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaFlowDetail(id) {
  return request({
    url: `/api/demo/erp_oa_flow/${id}`,
    method: 'get'
  })
}
export function createErpOaFlow(data) {
  return request({
    url: '/api/demo/erp_oa_flow',
    method: 'post',
    data
  })
}
export function updateErpOaFlow(id, data) {
  return request({
    url: '/api/demo/erp_oa_flow',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaFlow(id) {
  return request({
    url: `/api/demo/erp_oa_flow/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
