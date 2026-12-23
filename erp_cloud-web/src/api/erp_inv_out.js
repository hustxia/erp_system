import request, { toPageData } from '@/utils/request'

// 出库单接口：erp_inv_out（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvOutList(params) {
  return request({
    url: '/api/demo/erp_inv_out/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvOut(params) {
  return request({
    url: '/api/demo/erp_inv_out/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvOutDetail(id) {
  return request({
    url: `/api/demo/erp_inv_out/${id}`,
    method: 'get'
  })
}
export function createErpInvOut(data) {
  return request({
    url: '/api/demo/erp_inv_out',
    method: 'post',
    data
  })
}
export function updateErpInvOut(id, data) {
  return request({
    url: '/api/demo/erp_inv_out',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvOut(id) {
  return request({
    url: `/api/demo/erp_inv_out/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
