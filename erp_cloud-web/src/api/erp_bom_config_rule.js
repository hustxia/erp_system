import request, { toPageData } from '@/utils/request'

// 配置规则接口：erp_bom_config_rule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomConfigRuleList(params) {
  return request({
    url: '/api/demo/erp_bom_config_rule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomConfigRule(params) {
  return request({
    url: '/api/demo/erp_bom_config_rule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomConfigRuleDetail(id) {
  return request({
    url: `/api/demo/erp_bom_config_rule/${id}`,
    method: 'get'
  })
}
export function createErpBomConfigRule(data) {
  return request({
    url: '/api/demo/erp_bom_config_rule',
    method: 'post',
    data
  })
}
export function updateErpBomConfigRule(id, data) {
  return request({
    url: '/api/demo/erp_bom_config_rule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomConfigRule(id) {
  return request({
    url: `/api/demo/erp_bom_config_rule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
