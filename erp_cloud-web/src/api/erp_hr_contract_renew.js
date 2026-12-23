import request, { toPageData } from '@/utils/request'

// 合同续签接口：erp_hr_contract_renew（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrContractRenewList(params) {
  return request({
    url: '/api/demo/erp_hr_contract_renew/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrContractRenew(params) {
  return request({
    url: '/api/demo/erp_hr_contract_renew/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrContractRenewDetail(id) {
  return request({
    url: `/api/demo/erp_hr_contract_renew/${id}`,
    method: 'get'
  })
}
export function createErpHrContractRenew(data) {
  return request({
    url: '/api/demo/erp_hr_contract_renew',
    method: 'post',
    data
  })
}
export function updateErpHrContractRenew(id, data) {
  return request({
    url: '/api/demo/erp_hr_contract_renew',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrContractRenew(id) {
  return request({
    url: `/api/demo/erp_hr_contract_renew/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
