import request, { toPageData } from '@/utils/request'

// 客户等级接口：erp_customer_level（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerLevelList(params) {
  return request({
    url: '/api/demo/erp_customer_level/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerLevel(params) {
  return request({
    url: '/api/demo/erp_customer_level/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerLevelDetail(id) {
  return request({
    url: `/api/demo/erp_customer_level/${id}`,
    method: 'get'
  })
}
export function createErpCustomerLevel(data) {
  return request({
    url: '/api/demo/erp_customer_level',
    method: 'post',
    data
  })
}
export function updateErpCustomerLevel(id, data) {
  return request({
    url: '/api/demo/erp_customer_level',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerLevel(id) {
  return request({
    url: `/api/demo/erp_customer_level/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
