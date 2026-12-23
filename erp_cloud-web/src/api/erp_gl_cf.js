import request, { toPageData } from '@/utils/request'

// 现金流量表接口：erp_gl_cf（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlCfList(params) {
  return request({
    url: '/api/demo/erp_gl_cf/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlCf(params) {
  return request({
    url: '/api/demo/erp_gl_cf/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlCfDetail(id) {
  return request({
    url: `/api/demo/erp_gl_cf/${id}`,
    method: 'get'
  })
}
export function createErpGlCf(data) {
  return request({
    url: '/api/demo/erp_gl_cf',
    method: 'post',
    data
  })
}
export function updateErpGlCf(id, data) {
  return request({
    url: '/api/demo/erp_gl_cf',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlCf(id) {
  return request({
    url: `/api/demo/erp_gl_cf/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
