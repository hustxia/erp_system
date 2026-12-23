import request, { toPageData } from '@/utils/request'

// 现金长短款接口：erp_tb_cash_surplus（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbCashSurplusList(params) {
  return request({
    url: '/api/demo/erp_tb_cash_surplus/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbCashSurplus(params) {
  return request({
    url: '/api/demo/erp_tb_cash_surplus/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbCashSurplusDetail(id) {
  return request({
    url: `/api/demo/erp_tb_cash_surplus/${id}`,
    method: 'get'
  })
}
export function createErpTbCashSurplus(data) {
  return request({
    url: '/api/demo/erp_tb_cash_surplus',
    method: 'post',
    data
  })
}
export function updateErpTbCashSurplus(id, data) {
  return request({
    url: '/api/demo/erp_tb_cash_surplus',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbCashSurplus(id) {
  return request({
    url: `/api/demo/erp_tb_cash_surplus/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
