import request, { toPageData } from '@/utils/request'

// 采购结算接口：erp_ap_purchase_settle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApPurchaseSettleList(params) {
  return request({
    url: '/api/demo/erp_ap_purchase_settle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApPurchaseSettle(params) {
  return request({
    url: '/api/demo/erp_ap_purchase_settle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApPurchaseSettleDetail(id) {
  return request({
    url: `/api/demo/erp_ap_purchase_settle/${id}`,
    method: 'get'
  })
}
export function createErpApPurchaseSettle(data) {
  return request({
    url: '/api/demo/erp_ap_purchase_settle',
    method: 'post',
    data
  })
}
export function updateErpApPurchaseSettle(id, data) {
  return request({
    url: '/api/demo/erp_ap_purchase_settle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApPurchaseSettle(id) {
  return request({
    url: `/api/demo/erp_ap_purchase_settle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
