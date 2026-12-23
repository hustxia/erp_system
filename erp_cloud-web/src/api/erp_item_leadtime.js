import request, { toPageData } from '@/utils/request'

// 物料提前期接口：erp_item_leadtime（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemLeadtimeList(params) {
  return request({
    url: '/api/demo/erp_item_leadtime/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemLeadtime(params) {
  return request({
    url: '/api/demo/erp_item_leadtime/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemLeadtimeDetail(id) {
  return request({
    url: `/api/demo/erp_item_leadtime/${id}`,
    method: 'get'
  })
}
export function createErpItemLeadtime(data) {
  return request({
    url: '/api/demo/erp_item_leadtime',
    method: 'post',
    data
  })
}
export function updateErpItemLeadtime(id, data) {
  return request({
    url: '/api/demo/erp_item_leadtime',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemLeadtime(id) {
  return request({
    url: `/api/demo/erp_item_leadtime/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
