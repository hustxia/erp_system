import request, { toPageData } from '@/utils/request'

// 供应商余额接口：erp_ap_supplier_balance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApSupplierBalanceList(params) {
  return request({
    url: '/api/demo/erp_ap_supplier_balance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApSupplierBalance(params) {
  return request({
    url: '/api/demo/erp_ap_supplier_balance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApSupplierBalanceDetail(id) {
  return request({
    url: `/api/demo/erp_ap_supplier_balance/${id}`,
    method: 'get'
  })
}
export function createErpApSupplierBalance(data) {
  return request({
    url: '/api/demo/erp_ap_supplier_balance',
    method: 'post',
    data
  })
}
export function updateErpApSupplierBalance(id, data) {
  return request({
    url: '/api/demo/erp_ap_supplier_balance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApSupplierBalance(id) {
  return request({
    url: `/api/demo/erp_ap_supplier_balance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
