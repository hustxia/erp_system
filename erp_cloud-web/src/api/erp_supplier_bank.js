import request, { toPageData } from '@/utils/request'

// 供应商银行接口：erp_supplier_bank（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierBankList(params) {
  return request({
    url: '/api/demo/erp_supplier_bank/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierBank(params) {
  return request({
    url: '/api/demo/erp_supplier_bank/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierBankDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_bank/${id}`,
    method: 'get'
  })
}
export function createErpSupplierBank(data) {
  return request({
    url: '/api/demo/erp_supplier_bank',
    method: 'post',
    data
  })
}
export function updateErpSupplierBank(id, data) {
  return request({
    url: '/api/demo/erp_supplier_bank',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierBank(id) {
  return request({
    url: `/api/demo/erp_supplier_bank/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
