import request, { toPageData } from '@/utils/request'

// 会计期间接口：erp_gl_period（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlPeriodList(params) {
  return request({
    url: '/api/demo/erp_gl_period/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlPeriod(params) {
  return request({
    url: '/api/demo/erp_gl_period/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlPeriodDetail(id) {
  return request({
    url: `/api/demo/erp_gl_period/${id}`,
    method: 'get'
  })
}
export function createErpGlPeriod(data) {
  return request({
    url: '/api/demo/erp_gl_period',
    method: 'post',
    data
  })
}
export function updateErpGlPeriod(id, data) {
  return request({
    url: '/api/demo/erp_gl_period',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlPeriod(id) {
  return request({
    url: `/api/demo/erp_gl_period/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
