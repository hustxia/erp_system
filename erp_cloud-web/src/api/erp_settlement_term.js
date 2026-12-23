import request, { toPageData } from '@/utils/request'

// 结算条件接口：erp_settlement_term（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSettlementTermList(params) {
  return request({
    url: '/api/demo/erp_settlement_term/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSettlementTerm(params) {
  return request({
    url: '/api/demo/erp_settlement_term/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSettlementTermDetail(id) {
  return request({
    url: `/api/demo/erp_settlement_term/${id}`,
    method: 'get'
  })
}
export function createErpSettlementTerm(data) {
  return request({
    url: '/api/demo/erp_settlement_term',
    method: 'post',
    data
  })
}
export function updateErpSettlementTerm(id, data) {
  return request({
    url: '/api/demo/erp_settlement_term',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSettlementTerm(id) {
  return request({
    url: `/api/demo/erp_settlement_term/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
