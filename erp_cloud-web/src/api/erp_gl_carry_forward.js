import request, { toPageData } from '@/utils/request'

// 结转损益接口：erp_gl_carry_forward（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpGlCarryForwardList(params) {
  return request({
    url: '/api/demo/erp_gl_carry_forward/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpGlCarryForward(params) {
  return request({
    url: '/api/demo/erp_gl_carry_forward/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpGlCarryForwardDetail(id) {
  return request({
    url: `/api/demo/erp_gl_carry_forward/${id}`,
    method: 'get'
  })
}
export function createErpGlCarryForward(data) {
  return request({
    url: '/api/demo/erp_gl_carry_forward',
    method: 'post',
    data
  })
}
export function updateErpGlCarryForward(id, data) {
  return request({
    url: '/api/demo/erp_gl_carry_forward',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpGlCarryForward(id) {
  return request({
    url: `/api/demo/erp_gl_carry_forward/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
