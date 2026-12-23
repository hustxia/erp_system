import request, { toPageData } from '@/utils/request'

// 应付单接口：erp_ap_bill（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApBillList(params) {
  return request({
    url: '/api/demo/erp_ap_bill/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApBill(params) {
  return request({
    url: '/api/demo/erp_ap_bill/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApBillDetail(id) {
  return request({
    url: `/api/demo/erp_ap_bill/${id}`,
    method: 'get'
  })
}
export function createErpApBill(data) {
  return request({
    url: '/api/demo/erp_ap_bill',
    method: 'post',
    data
  })
}
export function updateErpApBill(id, data) {
  return request({
    url: '/api/demo/erp_ap_bill',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApBill(id) {
  return request({
    url: `/api/demo/erp_ap_bill/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
