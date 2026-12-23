import request, { toPageData } from '@/utils/request'

// 折旧规则接口：erp_fa_depreciation_rule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaDepreciationRuleList(params) {
  return request({
    url: '/api/demo/erp_fa_depreciation_rule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaDepreciationRule(params) {
  return request({
    url: '/api/demo/erp_fa_depreciation_rule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaDepreciationRuleDetail(id) {
  return request({
    url: `/api/demo/erp_fa_depreciation_rule/${id}`,
    method: 'get'
  })
}
export function createErpFaDepreciationRule(data) {
  return request({
    url: '/api/demo/erp_fa_depreciation_rule',
    method: 'post',
    data
  })
}
export function updateErpFaDepreciationRule(id, data) {
  return request({
    url: '/api/demo/erp_fa_depreciation_rule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaDepreciationRule(id) {
  return request({
    url: `/api/demo/erp_fa_depreciation_rule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
