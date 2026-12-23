import request, { toPageData } from '@/utils/request'

// 供应商应付余额接口：erp_supplier_ap（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierApList(params) {
  return request({
    url: '/api/demo/erp_supplier_ap/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierAp(params) {
  return request({
    url: '/api/demo/erp_supplier_ap/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierApDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_ap/${id}`,
    method: 'get'
  })
}
export function createErpSupplierAp(data) {
  return request({
    url: '/api/demo/erp_supplier_ap',
    method: 'post',
    data
  })
}
export function updateErpSupplierAp(id, data) {
  return request({
    url: '/api/demo/erp_supplier_ap',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierAp(id) {
  return request({
    url: `/api/demo/erp_supplier_ap/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
