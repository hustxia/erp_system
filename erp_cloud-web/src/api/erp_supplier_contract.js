import request, { toPageData } from '@/utils/request'

// 供应商合同接口：erp_supplier_contract（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierContractList(params) {
  return request({
    url: '/api/demo/erp_supplier_contract/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierContract(params) {
  return request({
    url: '/api/demo/erp_supplier_contract/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierContractDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_contract/${id}`,
    method: 'get'
  })
}
export function createErpSupplierContract(data) {
  return request({
    url: '/api/demo/erp_supplier_contract',
    method: 'post',
    data
  })
}
export function updateErpSupplierContract(id, data) {
  return request({
    url: '/api/demo/erp_supplier_contract',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierContract(id) {
  return request({
    url: `/api/demo/erp_supplier_contract/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
