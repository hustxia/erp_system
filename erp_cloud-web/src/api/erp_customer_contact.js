import request, { toPageData } from '@/utils/request'

// 客户联系人接口：erp_customer_contact（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCustomerContactList(params) {
  return request({
    url: '/api/demo/erp_customer_contact/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCustomerContact(params) {
  return request({
    url: '/api/demo/erp_customer_contact/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCustomerContactDetail(id) {
  return request({
    url: `/api/demo/erp_customer_contact/${id}`,
    method: 'get'
  })
}
export function createErpCustomerContact(data) {
  return request({
    url: '/api/demo/erp_customer_contact',
    method: 'post',
    data
  })
}
export function updateErpCustomerContact(id, data) {
  return request({
    url: '/api/demo/erp_customer_contact',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCustomerContact(id) {
  return request({
    url: `/api/demo/erp_customer_contact/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
