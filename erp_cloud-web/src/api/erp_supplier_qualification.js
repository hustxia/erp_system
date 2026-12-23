import request, { toPageData } from '@/utils/request'

// 供应商资质接口：erp_supplier_qualification（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierQualificationList(params) {
  return request({
    url: '/api/demo/erp_supplier_qualification/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierQualification(params) {
  return request({
    url: '/api/demo/erp_supplier_qualification/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierQualificationDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_qualification/${id}`,
    method: 'get'
  })
}
export function createErpSupplierQualification(data) {
  return request({
    url: '/api/demo/erp_supplier_qualification',
    method: 'post',
    data
  })
}
export function updateErpSupplierQualification(id, data) {
  return request({
    url: '/api/demo/erp_supplier_qualification',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierQualification(id) {
  return request({
    url: `/api/demo/erp_supplier_qualification/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
