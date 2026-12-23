import request, { toPageData } from '@/utils/request'

// MRP结果接口：erp_mrp_result（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpResultList(params) {
  return request({
    url: '/api/demo/erp_mrp_result/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpResult(params) {
  return request({
    url: '/api/demo/erp_mrp_result/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpResultDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_result/${id}`,
    method: 'get'
  })
}
export function createErpMrpResult(data) {
  return request({
    url: '/api/demo/erp_mrp_result',
    method: 'post',
    data
  })
}
export function updateErpMrpResult(id, data) {
  return request({
    url: '/api/demo/erp_mrp_result',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpResult(id) {
  return request({
    url: `/api/demo/erp_mrp_result/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
