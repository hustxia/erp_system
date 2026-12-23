import request, { toPageData } from '@/utils/request'

// 扣款单接口：erp_ap_deduction（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApDeductionList(params) {
  return request({
    url: '/api/demo/erp_ap_deduction/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApDeduction(params) {
  return request({
    url: '/api/demo/erp_ap_deduction/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApDeductionDetail(id) {
  return request({
    url: `/api/demo/erp_ap_deduction/${id}`,
    method: 'get'
  })
}
export function createErpApDeduction(data) {
  return request({
    url: '/api/demo/erp_ap_deduction',
    method: 'post',
    data
  })
}
export function updateErpApDeduction(id, data) {
  return request({
    url: '/api/demo/erp_ap_deduction',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApDeduction(id) {
  return request({
    url: `/api/demo/erp_ap_deduction/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
