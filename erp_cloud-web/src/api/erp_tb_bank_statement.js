import request, { toPageData } from '@/utils/request'

// 银行流水接口：erp_tb_bank_statement（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbBankStatementList(params) {
  return request({
    url: '/api/demo/erp_tb_bank_statement/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbBankStatement(params) {
  return request({
    url: '/api/demo/erp_tb_bank_statement/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbBankStatementDetail(id) {
  return request({
    url: `/api/demo/erp_tb_bank_statement/${id}`,
    method: 'get'
  })
}
export function createErpTbBankStatement(data) {
  return request({
    url: '/api/demo/erp_tb_bank_statement',
    method: 'post',
    data
  })
}
export function updateErpTbBankStatement(id, data) {
  return request({
    url: '/api/demo/erp_tb_bank_statement',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbBankStatement(id) {
  return request({
    url: `/api/demo/erp_tb_bank_statement/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
