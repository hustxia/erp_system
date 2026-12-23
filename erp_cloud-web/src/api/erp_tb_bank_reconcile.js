import request, { toPageData } from '@/utils/request'

// 银行对账接口：erp_tb_bank_reconcile（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbBankReconcileList(params) {
  return request({
    url: '/api/demo/erp_tb_bank_reconcile/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbBankReconcile(params) {
  return request({
    url: '/api/demo/erp_tb_bank_reconcile/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbBankReconcileDetail(id) {
  return request({
    url: `/api/demo/erp_tb_bank_reconcile/${id}`,
    method: 'get'
  })
}
export function createErpTbBankReconcile(data) {
  return request({
    url: '/api/demo/erp_tb_bank_reconcile',
    method: 'post',
    data
  })
}
export function updateErpTbBankReconcile(id, data) {
  return request({
    url: '/api/demo/erp_tb_bank_reconcile',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbBankReconcile(id) {
  return request({
    url: `/api/demo/erp_tb_bank_reconcile/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
