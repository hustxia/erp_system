import request, { toPageData } from '@/utils/request'

// 借款合同接口：erp_tb_loan（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbLoanList(params) {
  return request({
    url: '/api/demo/erp_tb_loan/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbLoan(params) {
  return request({
    url: '/api/demo/erp_tb_loan/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbLoanDetail(id) {
  return request({
    url: `/api/demo/erp_tb_loan/${id}`,
    method: 'get'
  })
}
export function createErpTbLoan(data) {
  return request({
    url: '/api/demo/erp_tb_loan',
    method: 'post',
    data
  })
}
export function updateErpTbLoan(id, data) {
  return request({
    url: '/api/demo/erp_tb_loan',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbLoan(id) {
  return request({
    url: `/api/demo/erp_tb_loan/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
