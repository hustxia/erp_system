import request, { toPageData } from '@/utils/request'

// 流程实例接口：erp_oa_flow_instance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaFlowInstanceList(params) {
  return request({
    url: '/api/demo/erp_oa_flow_instance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaFlowInstance(params) {
  return request({
    url: '/api/demo/erp_oa_flow_instance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaFlowInstanceDetail(id) {
  return request({
    url: `/api/demo/erp_oa_flow_instance/${id}`,
    method: 'get'
  })
}
export function createErpOaFlowInstance(data) {
  return request({
    url: '/api/demo/erp_oa_flow_instance',
    method: 'post',
    data
  })
}
export function updateErpOaFlowInstance(id, data) {
  return request({
    url: '/api/demo/erp_oa_flow_instance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaFlowInstance(id) {
  return request({
    url: `/api/demo/erp_oa_flow_instance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
