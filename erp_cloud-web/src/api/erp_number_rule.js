import request, { toPageData } from '@/utils/request'

// 编码规则接口：erp_number_rule（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpNumberRuleList(params) {
  return request({
    url: '/api/demo/erp_number_rule/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpNumberRule(params) {
  return request({
    url: '/api/demo/erp_number_rule/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpNumberRuleDetail(id) {
  return request({
    url: `/api/demo/erp_number_rule/${id}`,
    method: 'get'
  })
}
export function createErpNumberRule(data) {
  return request({
    url: '/api/demo/erp_number_rule',
    method: 'post',
    data
  })
}
export function updateErpNumberRule(id, data) {
  return request({
    url: '/api/demo/erp_number_rule',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpNumberRule(id) {
  return request({
    url: `/api/demo/erp_number_rule/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
