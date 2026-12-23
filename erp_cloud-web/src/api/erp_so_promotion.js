import request, { toPageData } from '@/utils/request'

// 促销活动接口：erp_so_promotion（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoPromotionList(params) {
  return request({
    url: '/api/demo/erp_so_promotion/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoPromotion(params) {
  return request({
    url: '/api/demo/erp_so_promotion/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoPromotionDetail(id) {
  return request({
    url: `/api/demo/erp_so_promotion/${id}`,
    method: 'get'
  })
}
export function createErpSoPromotion(data) {
  return request({
    url: '/api/demo/erp_so_promotion',
    method: 'post',
    data
  })
}
export function updateErpSoPromotion(id, data) {
  return request({
    url: '/api/demo/erp_so_promotion',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoPromotion(id) {
  return request({
    url: `/api/demo/erp_so_promotion/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
