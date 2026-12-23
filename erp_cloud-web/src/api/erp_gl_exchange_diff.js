import request, { toPageData } from '@/utils/request'

// 汇兑损益接口：erp_gl_exchange_diff（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlExchangeDiffList(params) {
  return request({
    url: '/api/demo/erp_gl_exchange_diff/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlExchangeDiff(params) {
  return request({
    url: '/api/demo/erp_gl_exchange_diff/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlExchangeDiffDetail(id) {
  return request({
    url: `/api/demo/erp_gl_exchange_diff/${id}`,
    method: 'get'
  })
}
export function createErpGlExchangeDiff(data) {
  return request({
    url: '/api/demo/erp_gl_exchange_diff',
    method: 'post',
    data
  })
}
export function updateErpGlExchangeDiff(id, data) {
  return request({
    url: '/api/demo/erp_gl_exchange_diff',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlExchangeDiff(id) {
  return request({
    url: `/api/demo/erp_gl_exchange_diff/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
