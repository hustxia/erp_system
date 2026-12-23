import request, { toPageData } from '@/utils/request'

// 提款记录接口：erp_tb_loan_draw（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbLoanDrawList(params) {
  return request({
    url: '/api/demo/erp_tb_loan_draw/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbLoanDraw(params) {
  return request({
    url: '/api/demo/erp_tb_loan_draw/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbLoanDrawDetail(id) {
  return request({
    url: `/api/demo/erp_tb_loan_draw/${id}`,
    method: 'get'
  })
}
export function createErpTbLoanDraw(data) {
  return request({
    url: '/api/demo/erp_tb_loan_draw',
    method: 'post',
    data
  })
}
export function updateErpTbLoanDraw(id, data) {
  return request({
    url: '/api/demo/erp_tb_loan_draw',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbLoanDraw(id) {
  return request({
    url: `/api/demo/erp_tb_loan_draw/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
