import request, { toPageData } from '@/utils/request'

// 物料价目表接口：erp_item_price_list（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemPriceListList(params) {
  return request({
    url: '/api/demo/erp_item_price_list/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemPriceList(params) {
  return request({
    url: '/api/demo/erp_item_price_list/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemPriceListDetail(id) {
  return request({
    url: `/api/demo/erp_item_price_list/${id}`,
    method: 'get'
  })
}
export function createErpItemPriceList(data) {
  return request({
    url: '/api/demo/erp_item_price_list',
    method: 'post',
    data
  })
}
export function updateErpItemPriceList(id, data) {
  return request({
    url: '/api/demo/erp_item_price_list',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemPriceList(id) {
  return request({
    url: `/api/demo/erp_item_price_list/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
