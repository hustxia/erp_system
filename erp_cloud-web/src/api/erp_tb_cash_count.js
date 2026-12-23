import request, { toPageData } from '@/utils/request'

// 现金盘点接口：erp_tb_cash_count（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbCashCountList(params) {
  return request({
    url: '/api/demo/erp_tb_cash_count/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbCashCount(params) {
  return request({
    url: '/api/demo/erp_tb_cash_count/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbCashCountDetail(id) {
  return request({
    url: `/api/demo/erp_tb_cash_count/${id}`,
    method: 'get'
  })
}
export function createErpTbCashCount(data) {
  return request({
    url: '/api/demo/erp_tb_cash_count',
    method: 'post',
    data
  })
}
export function updateErpTbCashCount(id, data) {
  return request({
    url: '/api/demo/erp_tb_cash_count',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbCashCount(id) {
  return request({
    url: `/api/demo/erp_tb_cash_count/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
