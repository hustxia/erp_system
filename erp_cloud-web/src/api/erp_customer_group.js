import request, { toPageData } from '@/utils/request'

// 客户分组接口：erp_customer_group（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerGroupList(params) {
  return request({
    url: '/api/demo/erp_customer_group/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerGroup(params) {
  return request({
    url: '/api/demo/erp_customer_group/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerGroupDetail(id) {
  return request({
    url: `/api/demo/erp_customer_group/${id}`,
    method: 'get'
  })
}
export function createErpCustomerGroup(data) {
  return request({
    url: '/api/demo/erp_customer_group',
    method: 'post',
    data
  })
}
export function updateErpCustomerGroup(id, data) {
  return request({
    url: '/api/demo/erp_customer_group',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerGroup(id) {
  return request({
    url: `/api/demo/erp_customer_group/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
