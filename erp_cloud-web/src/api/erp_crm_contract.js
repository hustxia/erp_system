import request, { toPageData } from '@/utils/request'

// 客户合同接口：erp_crm_contract（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmContractList(params) {
  return request({
    url: '/api/demo/erp_crm_contract/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmContract(params) {
  return request({
    url: '/api/demo/erp_crm_contract/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmContractDetail(id) {
  return request({
    url: `/api/demo/erp_crm_contract/${id}`,
    method: 'get'
  })
}
export function createErpCrmContract(data) {
  return request({
    url: '/api/demo/erp_crm_contract',
    method: 'post',
    data
  })
}
export function updateErpCrmContract(id, data) {
  return request({
    url: '/api/demo/erp_crm_contract',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmContract(id) {
  return request({
    url: `/api/demo/erp_crm_contract/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
