import request, { toPageData } from '@/utils/request'

// 还款记录接口：erp_tb_loan_repay（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbLoanRepayList(params) {
  return request({
    url: '/api/demo/erp_tb_loan_repay/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbLoanRepay(params) {
  return request({
    url: '/api/demo/erp_tb_loan_repay/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbLoanRepayDetail(id) {
  return request({
    url: `/api/demo/erp_tb_loan_repay/${id}`,
    method: 'get'
  })
}
export function createErpTbLoanRepay(data) {
  return request({
    url: '/api/demo/erp_tb_loan_repay',
    method: 'post',
    data
  })
}
export function updateErpTbLoanRepay(id, data) {
  return request({
    url: '/api/demo/erp_tb_loan_repay',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbLoanRepay(id) {
  return request({
    url: `/api/demo/erp_tb_loan_repay/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
