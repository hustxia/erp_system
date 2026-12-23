import request, { toPageData } from '@/utils/request'

// 劳动合同接口：erp_hr_contract（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrContractList(params) {
  return request({
    url: '/api/demo/erp_hr_contract/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrContract(params) {
  return request({
    url: '/api/demo/erp_hr_contract/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrContractDetail(id) {
  return request({
    url: `/api/demo/erp_hr_contract/${id}`,
    method: 'get'
  })
}
export function createErpHrContract(data) {
  return request({
    url: '/api/demo/erp_hr_contract',
    method: 'post',
    data
  })
}
export function updateErpHrContract(id, data) {
  return request({
    url: '/api/demo/erp_hr_contract',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrContract(id) {
  return request({
    url: `/api/demo/erp_hr_contract/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
