import request, { toPageData } from '@/utils/request'

// 银行档案接口：erp_bank（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBankList(params) {
  return request({
    url: '/api/demo/erp_bank/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBank(params) {
  return request({
    url: '/api/demo/erp_bank/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBankDetail(id) {
  return request({
    url: `/api/demo/erp_bank/${id}`,
    method: 'get'
  })
}
export function createErpBank(data) {
  return request({
    url: '/api/demo/erp_bank',
    method: 'post',
    data
  })
}
export function updateErpBank(id, data) {
  return request({
    url: '/api/demo/erp_bank',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBank(id) {
  return request({
    url: `/api/demo/erp_bank/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
