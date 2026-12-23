import request, { toPageData } from '@/utils/request'

// 对账明细接口：erp_tb_bank_reconcile_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbBankReconcileItemList(params) {
  return request({
    url: '/api/demo/erp_tb_bank_reconcile_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbBankReconcileItem(params) {
  return request({
    url: '/api/demo/erp_tb_bank_reconcile_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbBankReconcileItemDetail(id) {
  return request({
    url: `/api/demo/erp_tb_bank_reconcile_item/${id}`,
    method: 'get'
  })
}
export function createErpTbBankReconcileItem(data) {
  return request({
    url: '/api/demo/erp_tb_bank_reconcile_item',
    method: 'post',
    data
  })
}
export function updateErpTbBankReconcileItem(id, data) {
  return request({
    url: '/api/demo/erp_tb_bank_reconcile_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbBankReconcileItem(id) {
  return request({
    url: `/api/demo/erp_tb_bank_reconcile_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
