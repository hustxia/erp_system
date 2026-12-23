import request, { toPageData } from '@/utils/request'

// 供应商档案接口：erp_supplier（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierList(params) {
  return request({
    url: '/api/demo/erp_supplier/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplier(params) {
  return request({
    url: '/api/demo/erp_supplier/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierDetail(id) {
  return request({
    url: `/api/demo/erp_supplier/${id}`,
    method: 'get'
  })
}
export function createErpSupplier(data) {
  return request({
    url: '/api/demo/erp_supplier',
    method: 'post',
    data
  })
}
export function updateErpSupplier(id, data) {
  return request({
    url: '/api/demo/erp_supplier',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplier(id) {
  return request({
    url: `/api/demo/erp_supplier/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
