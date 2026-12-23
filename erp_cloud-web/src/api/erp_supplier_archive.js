import request, { toPageData } from '@/utils/request'

// 供应商归档接口：erp_supplier_archive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierArchiveList(params) {
  return request({
    url: '/api/demo/erp_supplier_archive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierArchive(params) {
  return request({
    url: '/api/demo/erp_supplier_archive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierArchiveDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_archive/${id}`,
    method: 'get'
  })
}
export function createErpSupplierArchive(data) {
  return request({
    url: '/api/demo/erp_supplier_archive',
    method: 'post',
    data
  })
}
export function updateErpSupplierArchive(id, data) {
  return request({
    url: '/api/demo/erp_supplier_archive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierArchive(id) {
  return request({
    url: `/api/demo/erp_supplier_archive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
