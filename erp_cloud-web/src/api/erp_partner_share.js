import request, { toPageData } from '@/utils/request'

// 合作分成接口：erp_partner_share（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPartnerShareList(params) {
  return request({
    url: '/api/demo/erp_partner_share/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPartnerShare(params) {
  return request({
    url: '/api/demo/erp_partner_share/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPartnerShareDetail(id) {
  return request({
    url: `/api/demo/erp_partner_share/${id}`,
    method: 'get'
  })
}
export function createErpPartnerShare(data) {
  return request({
    url: '/api/demo/erp_partner_share',
    method: 'post',
    data
  })
}
export function updateErpPartnerShare(id, data) {
  return request({
    url: '/api/demo/erp_partner_share',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPartnerShare(id) {
  return request({
    url: `/api/demo/erp_partner_share/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
