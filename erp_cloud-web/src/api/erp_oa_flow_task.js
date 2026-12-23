import request, { toPageData } from '@/utils/request'

// 流程任务接口：erp_oa_flow_task（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaFlowTaskList(params) {
  return request({
    url: '/api/demo/erp_oa_flow_task/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaFlowTask(params) {
  return request({
    url: '/api/demo/erp_oa_flow_task/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaFlowTaskDetail(id) {
  return request({
    url: `/api/demo/erp_oa_flow_task/${id}`,
    method: 'get'
  })
}
export function createErpOaFlowTask(data) {
  return request({
    url: '/api/demo/erp_oa_flow_task',
    method: 'post',
    data
  })
}
export function updateErpOaFlowTask(id, data) {
  return request({
    url: '/api/demo/erp_oa_flow_task',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaFlowTask(id) {
  return request({
    url: `/api/demo/erp_oa_flow_task/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
