import request, { toPageData } from '@/utils/request'

// 预付款接口：erp_ap_prepayment（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApPrepaymentList(params) {
  return request({
    url: '/api/demo/erp_ap_prepayment/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApPrepayment(params) {
  return request({
    url: '/api/demo/erp_ap_prepayment/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApPrepaymentDetail(id) {
  return request({
    url: `/api/demo/erp_ap_prepayment/${id}`,
    method: 'get'
  })
}
export function createErpApPrepayment(data) {
  return request({
    url: '/api/demo/erp_ap_prepayment',
    method: 'post',
    data
  })
}
export function updateErpApPrepayment(id, data) {
  return request({
    url: '/api/demo/erp_ap_prepayment',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApPrepayment(id) {
  return request({
    url: `/api/demo/erp_ap_prepayment/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
