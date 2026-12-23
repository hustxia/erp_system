import request, { toPageData } from '@/utils/request'

// 供应商黑名单接口：erp_supplier_blacklist（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierBlacklistList(params) {
  return request({
    url: '/api/demo/erp_supplier_blacklist/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierBlacklist(params) {
  return request({
    url: '/api/demo/erp_supplier_blacklist/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierBlacklistDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_blacklist/${id}`,
    method: 'get'
  })
}
export function createErpSupplierBlacklist(data) {
  return request({
    url: '/api/demo/erp_supplier_blacklist',
    method: 'post',
    data
  })
}
export function updateErpSupplierBlacklist(id, data) {
  return request({
    url: '/api/demo/erp_supplier_blacklist',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierBlacklist(id) {
  return request({
    url: `/api/demo/erp_supplier_blacklist/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
