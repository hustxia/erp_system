import request, { toPageData } from '@/utils/request'

// 提成规则接口：erp_so_commission_rule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoCommissionRuleList(params) {
  return request({
    url: '/api/demo/erp_so_commission_rule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoCommissionRule(params) {
  return request({
    url: '/api/demo/erp_so_commission_rule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoCommissionRuleDetail(id) {
  return request({
    url: `/api/demo/erp_so_commission_rule/${id}`,
    method: 'get'
  })
}
export function createErpSoCommissionRule(data) {
  return request({
    url: '/api/demo/erp_so_commission_rule',
    method: 'post',
    data
  })
}
export function updateErpSoCommissionRule(id, data) {
  return request({
    url: '/api/demo/erp_so_commission_rule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoCommissionRule(id) {
  return request({
    url: `/api/demo/erp_so_commission_rule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
