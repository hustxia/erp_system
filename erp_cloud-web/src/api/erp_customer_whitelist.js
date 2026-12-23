import request, { toPageData } from '@/utils/request'

// 客户白名单接口：erp_customer_whitelist（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerWhitelistList(params) {
  return request({
    url: '/api/demo/erp_customer_whitelist/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerWhitelist(params) {
  return request({
    url: '/api/demo/erp_customer_whitelist/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerWhitelistDetail(id) {
  return request({
    url: `/api/demo/erp_customer_whitelist/${id}`,
    method: 'get'
  })
}
export function createErpCustomerWhitelist(data) {
  return request({
    url: '/api/demo/erp_customer_whitelist',
    method: 'post',
    data
  })
}
export function updateErpCustomerWhitelist(id, data) {
  return request({
    url: '/api/demo/erp_customer_whitelist',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerWhitelist(id) {
  return request({
    url: `/api/demo/erp_customer_whitelist/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
