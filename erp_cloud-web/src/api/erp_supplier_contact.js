import request, { toPageData } from '@/utils/request'

// 供应商联系人接口：erp_supplier_contact（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierContactList(params) {
  return request({
    url: '/api/demo/erp_supplier_contact/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierContact(params) {
  return request({
    url: '/api/demo/erp_supplier_contact/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierContactDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_contact/${id}`,
    method: 'get'
  })
}
export function createErpSupplierContact(data) {
  return request({
    url: '/api/demo/erp_supplier_contact',
    method: 'post',
    data
  })
}
export function updateErpSupplierContact(id, data) {
  return request({
    url: '/api/demo/erp_supplier_contact',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierContact(id) {
  return request({
    url: `/api/demo/erp_supplier_contact/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
