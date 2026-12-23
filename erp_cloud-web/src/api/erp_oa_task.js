import request, { toPageData } from '@/utils/request'

// 待办任务接口：erp_oa_task（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaTaskList(params) {
  return request({
    url: '/api/demo/erp_oa_task/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaTask(params) {
  return request({
    url: '/api/demo/erp_oa_task/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaTaskDetail(id) {
  return request({
    url: `/api/demo/erp_oa_task/${id}`,
    method: 'get'
  })
}
export function createErpOaTask(data) {
  return request({
    url: '/api/demo/erp_oa_task',
    method: 'post',
    data
  })
}
export function updateErpOaTask(id, data) {
  return request({
    url: '/api/demo/erp_oa_task',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaTask(id) {
  return request({
    url: `/api/demo/erp_oa_task/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
