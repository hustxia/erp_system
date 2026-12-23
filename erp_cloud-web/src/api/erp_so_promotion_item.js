import request, { toPageData } from '@/utils/request'

// 促销明细接口：erp_so_promotion_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoPromotionItemList(params) {
  return request({
    url: '/api/demo/erp_so_promotion_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoPromotionItem(params) {
  return request({
    url: '/api/demo/erp_so_promotion_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoPromotionItemDetail(id) {
  return request({
    url: `/api/demo/erp_so_promotion_item/${id}`,
    method: 'get'
  })
}
export function createErpSoPromotionItem(data) {
  return request({
    url: '/api/demo/erp_so_promotion_item',
    method: 'post',
    data
  })
}
export function updateErpSoPromotionItem(id, data) {
  return request({
    url: '/api/demo/erp_so_promotion_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoPromotionItem(id) {
  return request({
    url: `/api/demo/erp_so_promotion_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
