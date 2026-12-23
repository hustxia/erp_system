import request, { toPageData } from '@/utils/request'

// 库存估值接口：erp_inv_valuation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvValuationList(params) {
  return request({
    url: '/api/demo/erp_inv_valuation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvValuation(params) {
  return request({
    url: '/api/demo/erp_inv_valuation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvValuationDetail(id) {
  return request({
    url: `/api/demo/erp_inv_valuation/${id}`,
    method: 'get'
  })
}
export function createErpInvValuation(data) {
  return request({
    url: '/api/demo/erp_inv_valuation',
    method: 'post',
    data
  })
}
export function updateErpInvValuation(id, data) {
  return request({
    url: '/api/demo/erp_inv_valuation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvValuation(id) {
  return request({
    url: `/api/demo/erp_inv_valuation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
