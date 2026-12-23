import request, { toPageData } from '@/utils/request'

// 供应商等级接口：erp_supplier_level（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierLevelList(params) {
  return request({
    url: '/api/demo/erp_supplier_level/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierLevel(params) {
  return request({
    url: '/api/demo/erp_supplier_level/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierLevelDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_level/${id}`,
    method: 'get'
  })
}
export function createErpSupplierLevel(data) {
  return request({
    url: '/api/demo/erp_supplier_level',
    method: 'post',
    data
  })
}
export function updateErpSupplierLevel(id, data) {
  return request({
    url: '/api/demo/erp_supplier_level',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierLevel(id) {
  return request({
    url: `/api/demo/erp_supplier_level/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
