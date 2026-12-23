import request, { toPageData } from '@/utils/request'

// 客户合同接口：erp_customer_contract（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerContractList(params) {
  return request({
    url: '/api/demo/erp_customer_contract/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerContract(params) {
  return request({
    url: '/api/demo/erp_customer_contract/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerContractDetail(id) {
  return request({
    url: `/api/demo/erp_customer_contract/${id}`,
    method: 'get'
  })
}
export function createErpCustomerContract(data) {
  return request({
    url: '/api/demo/erp_customer_contract',
    method: 'post',
    data
  })
}
export function updateErpCustomerContract(id, data) {
  return request({
    url: '/api/demo/erp_customer_contract',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerContract(id) {
  return request({
    url: `/api/demo/erp_customer_contract/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
