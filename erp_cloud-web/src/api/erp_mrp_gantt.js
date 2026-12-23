import request, { toPageData } from '@/utils/request'

// 甘特图配置接口：erp_mrp_gantt（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpGanttList(params) {
  return request({
    url: '/api/demo/erp_mrp_gantt/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpGantt(params) {
  return request({
    url: '/api/demo/erp_mrp_gantt/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpGanttDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_gantt/${id}`,
    method: 'get'
  })
}
export function createErpMrpGantt(data) {
  return request({
    url: '/api/demo/erp_mrp_gantt',
    method: 'post',
    data
  })
}
export function updateErpMrpGantt(id, data) {
  return request({
    url: '/api/demo/erp_mrp_gantt',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpGantt(id) {
  return request({
    url: `/api/demo/erp_mrp_gantt/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
