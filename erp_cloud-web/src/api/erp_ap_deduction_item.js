import request, { toPageData } from '@/utils/request'

// 扣款明细接口：erp_ap_deduction_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApDeductionItemList(params) {
  return request({
    url: '/api/demo/erp_ap_deduction_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApDeductionItem(params) {
  return request({
    url: '/api/demo/erp_ap_deduction_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApDeductionItemDetail(id) {
  return request({
    url: `/api/demo/erp_ap_deduction_item/${id}`,
    method: 'get'
  })
}
export function createErpApDeductionItem(data) {
  return request({
    url: '/api/demo/erp_ap_deduction_item',
    method: 'post',
    data
  })
}
export function updateErpApDeductionItem(id, data) {
  return request({
    url: '/api/demo/erp_ap_deduction_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApDeductionItem(id) {
  return request({
    url: `/api/demo/erp_ap_deduction_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
