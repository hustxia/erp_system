import request, { toPageData } from '@/utils/request'

// 停机记录接口：erp_wo_downtime（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoDowntimeList(params) {
  return request({
    url: '/api/demo/erp_wo_downtime/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoDowntime(params) {
  return request({
    url: '/api/demo/erp_wo_downtime/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoDowntimeDetail(id) {
  return request({
    url: `/api/demo/erp_wo_downtime/${id}`,
    method: 'get'
  })
}
export function createErpWoDowntime(data) {
  return request({
    url: '/api/demo/erp_wo_downtime',
    method: 'post',
    data
  })
}
export function updateErpWoDowntime(id, data) {
  return request({
    url: '/api/demo/erp_wo_downtime',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoDowntime(id) {
  return request({
    url: `/api/demo/erp_wo_downtime/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
