import request, { toPageData } from '@/utils/request'

// 建议订单接口：erp_mrp_suggestion（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpSuggestionList(params) {
  return request({
    url: '/api/demo/erp_mrp_suggestion/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpSuggestion(params) {
  return request({
    url: '/api/demo/erp_mrp_suggestion/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpSuggestionDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_suggestion/${id}`,
    method: 'get'
  })
}
export function createErpMrpSuggestion(data) {
  return request({
    url: '/api/demo/erp_mrp_suggestion',
    method: 'post',
    data
  })
}
export function updateErpMrpSuggestion(id, data) {
  return request({
    url: '/api/demo/erp_mrp_suggestion',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpSuggestion(id) {
  return request({
    url: `/api/demo/erp_mrp_suggestion/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
