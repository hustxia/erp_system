import request, { toPageData } from '@/utils/request'

// 库存周转接口：erp_inv_turnover（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvTurnoverList(params) {
  return request({
    url: '/api/demo/erp_inv_turnover/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvTurnover(params) {
  return request({
    url: '/api/demo/erp_inv_turnover/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvTurnoverDetail(id) {
  return request({
    url: `/api/demo/erp_inv_turnover/${id}`,
    method: 'get'
  })
}
export function createErpInvTurnover(data) {
  return request({
    url: '/api/demo/erp_inv_turnover',
    method: 'post',
    data
  })
}
export function updateErpInvTurnover(id, data) {
  return request({
    url: '/api/demo/erp_inv_turnover',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvTurnover(id) {
  return request({
    url: `/api/demo/erp_inv_turnover/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
