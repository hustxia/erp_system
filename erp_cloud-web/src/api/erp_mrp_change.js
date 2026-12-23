import request, { toPageData } from '@/utils/request'

// 计划变更接口：erp_mrp_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpChangeList(params) {
  return request({
    url: '/api/demo/erp_mrp_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpChange(params) {
  return request({
    url: '/api/demo/erp_mrp_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpChangeDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_change/${id}`,
    method: 'get'
  })
}
export function createErpMrpChange(data) {
  return request({
    url: '/api/demo/erp_mrp_change',
    method: 'post',
    data
  })
}
export function updateErpMrpChange(id, data) {
  return request({
    url: '/api/demo/erp_mrp_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpChange(id) {
  return request({
    url: `/api/demo/erp_mrp_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
