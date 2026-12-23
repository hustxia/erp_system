import request, { toPageData } from '@/utils/request'

// 看板配置接口：erp_wo_kanban（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoKanbanList(params) {
  return request({
    url: '/api/demo/erp_wo_kanban/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoKanban(params) {
  return request({
    url: '/api/demo/erp_wo_kanban/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoKanbanDetail(id) {
  return request({
    url: `/api/demo/erp_wo_kanban/${id}`,
    method: 'get'
  })
}
export function createErpWoKanban(data) {
  return request({
    url: '/api/demo/erp_wo_kanban',
    method: 'post',
    data
  })
}
export function updateErpWoKanban(id, data) {
  return request({
    url: '/api/demo/erp_wo_kanban',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoKanban(id) {
  return request({
    url: `/api/demo/erp_wo_kanban/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
