import request, { toPageData } from '@/utils/request'

// 资产负债表接口：erp_gl_bs（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlBsList(params) {
  return request({
    url: '/api/demo/erp_gl_bs/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlBs(params) {
  return request({
    url: '/api/demo/erp_gl_bs/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlBsDetail(id) {
  return request({
    url: `/api/demo/erp_gl_bs/${id}`,
    method: 'get'
  })
}
export function createErpGlBs(data) {
  return request({
    url: '/api/demo/erp_gl_bs',
    method: 'post',
    data
  })
}
export function updateErpGlBs(id, data) {
  return request({
    url: '/api/demo/erp_gl_bs',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlBs(id) {
  return request({
    url: `/api/demo/erp_gl_bs/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
