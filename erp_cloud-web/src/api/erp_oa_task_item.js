import request, { toPageData } from '@/utils/request'

// 任务明细接口：erp_oa_task_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaTaskItemList(params) {
  return request({
    url: '/api/demo/erp_oa_task_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaTaskItem(params) {
  return request({
    url: '/api/demo/erp_oa_task_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaTaskItemDetail(id) {
  return request({
    url: `/api/demo/erp_oa_task_item/${id}`,
    method: 'get'
  })
}
export function createErpOaTaskItem(data) {
  return request({
    url: '/api/demo/erp_oa_task_item',
    method: 'post',
    data
  })
}
export function updateErpOaTaskItem(id, data) {
  return request({
    url: '/api/demo/erp_oa_task_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaTaskItem(id) {
  return request({
    url: `/api/demo/erp_oa_task_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
