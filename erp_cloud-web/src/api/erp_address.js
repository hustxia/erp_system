import request, { toPageData } from '@/utils/request'

// 地址簿接口：erp_address（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpAddressList(params) {
  return request({
    url: '/api/demo/erp_address/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpAddress(params) {
  return request({
    url: '/api/demo/erp_address/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpAddressDetail(id) {
  return request({
    url: `/api/demo/erp_address/${id}`,
    method: 'get'
  })
}
export function createErpAddress(data) {
  return request({
    url: '/api/demo/erp_address',
    method: 'post',
    data
  })
}
export function updateErpAddress(id, data) {
  return request({
    url: '/api/demo/erp_address',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpAddress(id) {
  return request({
    url: `/api/demo/erp_address/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
