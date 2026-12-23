import request, { toPageData } from '@/utils/request'

// 账项调整接口：erp_gl_adjust（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlAdjustList(params) {
  return request({
    url: '/api/demo/erp_gl_adjust/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlAdjust(params) {
  return request({
    url: '/api/demo/erp_gl_adjust/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlAdjustDetail(id) {
  return request({
    url: `/api/demo/erp_gl_adjust/${id}`,
    method: 'get'
  })
}
export function createErpGlAdjust(data) {
  return request({
    url: '/api/demo/erp_gl_adjust',
    method: 'post',
    data
  })
}
export function updateErpGlAdjust(id, data) {
  return request({
    url: '/api/demo/erp_gl_adjust',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlAdjust(id) {
  return request({
    url: `/api/demo/erp_gl_adjust/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
