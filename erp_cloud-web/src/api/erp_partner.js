import request, { toPageData } from '@/utils/request'

// 合作伙伴接口：erp_partner（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPartnerList(params) {
  return request({
    url: '/api/demo/erp_partner/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPartner(params) {
  return request({
    url: '/api/demo/erp_partner/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPartnerDetail(id) {
  return request({
    url: `/api/demo/erp_partner/${id}`,
    method: 'get'
  })
}
export function createErpPartner(data) {
  return request({
    url: '/api/demo/erp_partner',
    method: 'post',
    data
  })
}
export function updateErpPartner(id, data) {
  return request({
    url: '/api/demo/erp_partner',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPartner(id) {
  return request({
    url: `/api/demo/erp_partner/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
