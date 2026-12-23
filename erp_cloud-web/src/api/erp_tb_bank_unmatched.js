import request, { toPageData } from '@/utils/request'

// 未达账项接口：erp_tb_bank_unmatched（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbBankUnmatchedList(params) {
  return request({
    url: '/api/demo/erp_tb_bank_unmatched/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbBankUnmatched(params) {
  return request({
    url: '/api/demo/erp_tb_bank_unmatched/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbBankUnmatchedDetail(id) {
  return request({
    url: `/api/demo/erp_tb_bank_unmatched/${id}`,
    method: 'get'
  })
}
export function createErpTbBankUnmatched(data) {
  return request({
    url: '/api/demo/erp_tb_bank_unmatched',
    method: 'post',
    data
  })
}
export function updateErpTbBankUnmatched(id, data) {
  return request({
    url: '/api/demo/erp_tb_bank_unmatched',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbBankUnmatched(id) {
  return request({
    url: `/api/demo/erp_tb_bank_unmatched/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
