import request, { toPageData } from '@/utils/request'

// 供应商分组接口：erp_supplier_group（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierGroupList(params) {
  return request({
    url: '/api/demo/erp_supplier_group/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierGroup(params) {
  return request({
    url: '/api/demo/erp_supplier_group/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierGroupDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_group/${id}`,
    method: 'get'
  })
}
export function createErpSupplierGroup(data) {
  return request({
    url: '/api/demo/erp_supplier_group',
    method: 'post',
    data
  })
}
export function updateErpSupplierGroup(id, data) {
  return request({
    url: '/api/demo/erp_supplier_group',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierGroup(id) {
  return request({
    url: `/api/demo/erp_supplier_group/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
