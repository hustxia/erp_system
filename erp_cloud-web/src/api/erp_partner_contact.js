import request, { toPageData } from '@/utils/request'

// 合作伙伴联系人接口：erp_partner_contact（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPartnerContactList(params) {
  return request({
    url: '/api/demo/erp_partner_contact/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPartnerContact(params) {
  return request({
    url: '/api/demo/erp_partner_contact/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPartnerContactDetail(id) {
  return request({
    url: `/api/demo/erp_partner_contact/${id}`,
    method: 'get'
  })
}
export function createErpPartnerContact(data) {
  return request({
    url: '/api/demo/erp_partner_contact',
    method: 'post',
    data
  })
}
export function updateErpPartnerContact(id, data) {
  return request({
    url: '/api/demo/erp_partner_contact',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPartnerContact(id) {
  return request({
    url: `/api/demo/erp_partner_contact/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
