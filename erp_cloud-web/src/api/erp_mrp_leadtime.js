import request, { toPageData } from '@/utils/request'

// 提前期库接口：erp_mrp_leadtime（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpLeadtimeList(params) {
  return request({
    url: '/api/demo/erp_mrp_leadtime/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpLeadtime(params) {
  return request({
    url: '/api/demo/erp_mrp_leadtime/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpLeadtimeDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_leadtime/${id}`,
    method: 'get'
  })
}
export function createErpMrpLeadtime(data) {
  return request({
    url: '/api/demo/erp_mrp_leadtime',
    method: 'post',
    data
  })
}
export function updateErpMrpLeadtime(id, data) {
  return request({
    url: '/api/demo/erp_mrp_leadtime',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpLeadtime(id) {
  return request({
    url: `/api/demo/erp_mrp_leadtime/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
