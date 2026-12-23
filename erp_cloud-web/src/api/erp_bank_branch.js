import request, { toPageData } from '@/utils/request'

// 开户行档案接口：erp_bank_branch（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBankBranchList(params) {
  return request({
    url: '/api/demo/erp_bank_branch/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBankBranch(params) {
  return request({
    url: '/api/demo/erp_bank_branch/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBankBranchDetail(id) {
  return request({
    url: `/api/demo/erp_bank_branch/${id}`,
    method: 'get'
  })
}
export function createErpBankBranch(data) {
  return request({
    url: '/api/demo/erp_bank_branch',
    method: 'post',
    data
  })
}
export function updateErpBankBranch(id, data) {
  return request({
    url: '/api/demo/erp_bank_branch',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBankBranch(id) {
  return request({
    url: `/api/demo/erp_bank_branch/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
