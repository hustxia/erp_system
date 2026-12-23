import request, { toPageData } from '@/utils/request'

// 序列号库存接口：erp_inv_serial（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvSerialList(params) {
  return request({
    url: '/api/demo/erp_inv_serial/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvSerial(params) {
  return request({
    url: '/api/demo/erp_inv_serial/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvSerialDetail(id) {
  return request({
    url: `/api/demo/erp_inv_serial/${id}`,
    method: 'get'
  })
}
export function createErpInvSerial(data) {
  return request({
    url: '/api/demo/erp_inv_serial',
    method: 'post',
    data
  })
}
export function updateErpInvSerial(id, data) {
  return request({
    url: '/api/demo/erp_inv_serial',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvSerial(id) {
  return request({
    url: `/api/demo/erp_inv_serial/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
