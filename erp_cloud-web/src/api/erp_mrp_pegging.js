import request, { toPageData } from '@/utils/request'

// 供需追溯接口：erp_mrp_pegging（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpPeggingList(params) {
  return request({
    url: '/api/demo/erp_mrp_pegging/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpPegging(params) {
  return request({
    url: '/api/demo/erp_mrp_pegging/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpPeggingDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_pegging/${id}`,
    method: 'get'
  })
}
export function createErpMrpPegging(data) {
  return request({
    url: '/api/demo/erp_mrp_pegging',
    method: 'post',
    data
  })
}
export function updateErpMrpPegging(id, data) {
  return request({
    url: '/api/demo/erp_mrp_pegging',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpPegging(id) {
  return request({
    url: `/api/demo/erp_mrp_pegging/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
