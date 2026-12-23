import request, { toPageData } from '@/utils/request'

// 客户黑名单接口：erp_customer_blacklist（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerBlacklistList(params) {
  return request({
    url: '/api/demo/erp_customer_blacklist/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerBlacklist(params) {
  return request({
    url: '/api/demo/erp_customer_blacklist/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerBlacklistDetail(id) {
  return request({
    url: `/api/demo/erp_customer_blacklist/${id}`,
    method: 'get'
  })
}
export function createErpCustomerBlacklist(data) {
  return request({
    url: '/api/demo/erp_customer_blacklist',
    method: 'post',
    data
  })
}
export function updateErpCustomerBlacklist(id, data) {
  return request({
    url: '/api/demo/erp_customer_blacklist',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerBlacklist(id) {
  return request({
    url: `/api/demo/erp_customer_blacklist/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
