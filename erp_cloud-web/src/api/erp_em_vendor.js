import request, { toPageData } from '@/utils/request'

// 维修服务商接口：erp_em_vendor（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmVendorList(params) {
  return request({
    url: '/api/demo/erp_em_vendor/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmVendor(params) {
  return request({
    url: '/api/demo/erp_em_vendor/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmVendorDetail(id) {
  return request({
    url: `/api/demo/erp_em_vendor/${id}`,
    method: 'get'
  })
}
export function createErpEmVendor(data) {
  return request({
    url: '/api/demo/erp_em_vendor',
    method: 'post',
    data
  })
}
export function updateErpEmVendor(id, data) {
  return request({
    url: '/api/demo/erp_em_vendor',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmVendor(id) {
  return request({
    url: `/api/demo/erp_em_vendor/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
