import request, { toPageData } from '@/utils/request'

// 批量规则接口：erp_mrp_lot_rule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpLotRuleList(params) {
  return request({
    url: '/api/demo/erp_mrp_lot_rule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpLotRule(params) {
  return request({
    url: '/api/demo/erp_mrp_lot_rule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpLotRuleDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_lot_rule/${id}`,
    method: 'get'
  })
}
export function createErpMrpLotRule(data) {
  return request({
    url: '/api/demo/erp_mrp_lot_rule',
    method: 'post',
    data
  })
}
export function updateErpMrpLotRule(id, data) {
  return request({
    url: '/api/demo/erp_mrp_lot_rule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpLotRule(id) {
  return request({
    url: `/api/demo/erp_mrp_lot_rule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
