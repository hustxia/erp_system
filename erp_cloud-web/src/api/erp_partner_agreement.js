import request, { toPageData } from '@/utils/request'

// 合作协议接口：erp_partner_agreement（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPartnerAgreementList(params) {
  return request({
    url: '/api/demo/erp_partner_agreement/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPartnerAgreement(params) {
  return request({
    url: '/api/demo/erp_partner_agreement/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPartnerAgreementDetail(id) {
  return request({
    url: `/api/demo/erp_partner_agreement/${id}`,
    method: 'get'
  })
}
export function createErpPartnerAgreement(data) {
  return request({
    url: '/api/demo/erp_partner_agreement',
    method: 'post',
    data
  })
}
export function updateErpPartnerAgreement(id, data) {
  return request({
    url: '/api/demo/erp_partner_agreement',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPartnerAgreement(id) {
  return request({
    url: `/api/demo/erp_partner_agreement/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
