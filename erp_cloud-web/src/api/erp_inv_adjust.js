import request, { toPageData } from '@/utils/request'

// 库存调整接口：erp_inv_adjust（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvAdjustList(params) {
  return request({
    url: '/api/demo/erp_inv_adjust/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvAdjust(params) {
  return request({
    url: '/api/demo/erp_inv_adjust/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvAdjustDetail(id) {
  return request({
    url: `/api/demo/erp_inv_adjust/${id}`,
    method: 'get'
  })
}
export function createErpInvAdjust(data) {
  return request({
    url: '/api/demo/erp_inv_adjust',
    method: 'post',
    data
  })
}
export function updateErpInvAdjust(id, data) {
  return request({
    url: '/api/demo/erp_inv_adjust',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvAdjust(id) {
  return request({
    url: `/api/demo/erp_inv_adjust/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
