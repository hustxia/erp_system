import request, { toPageData } from '@/utils/request'

// 录用通知接口：erp_hr_offer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrOfferList(params) {
  return request({
    url: '/api/demo/erp_hr_offer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrOffer(params) {
  return request({
    url: '/api/demo/erp_hr_offer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrOfferDetail(id) {
  return request({
    url: `/api/demo/erp_hr_offer/${id}`,
    method: 'get'
  })
}
export function createErpHrOffer(data) {
  return request({
    url: '/api/demo/erp_hr_offer',
    method: 'post',
    data
  })
}
export function updateErpHrOffer(id, data) {
  return request({
    url: '/api/demo/erp_hr_offer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrOffer(id) {
  return request({
    url: `/api/demo/erp_hr_offer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
