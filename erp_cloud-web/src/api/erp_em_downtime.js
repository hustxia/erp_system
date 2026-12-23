import request, { toPageData } from '@/utils/request'

// 停机分析接口：erp_em_downtime（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmDowntimeList(params) {
  return request({
    url: '/api/demo/erp_em_downtime/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmDowntime(params) {
  return request({
    url: '/api/demo/erp_em_downtime/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmDowntimeDetail(id) {
  return request({
    url: `/api/demo/erp_em_downtime/${id}`,
    method: 'get'
  })
}
export function createErpEmDowntime(data) {
  return request({
    url: '/api/demo/erp_em_downtime',
    method: 'post',
    data
  })
}
export function updateErpEmDowntime(id, data) {
  return request({
    url: '/api/demo/erp_em_downtime',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmDowntime(id) {
  return request({
    url: `/api/demo/erp_em_downtime/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
