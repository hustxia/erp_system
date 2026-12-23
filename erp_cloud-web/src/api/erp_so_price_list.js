import request, { toPageData } from '@/utils/request'

// 价目表接口：erp_so_price_list（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoPriceListList(params) {
  return request({
    url: '/api/demo/erp_so_price_list/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoPriceList(params) {
  return request({
    url: '/api/demo/erp_so_price_list/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoPriceListDetail(id) {
  return request({
    url: `/api/demo/erp_so_price_list/${id}`,
    method: 'get'
  })
}
export function createErpSoPriceList(data) {
  return request({
    url: '/api/demo/erp_so_price_list',
    method: 'post',
    data
  })
}
export function updateErpSoPriceList(id, data) {
  return request({
    url: '/api/demo/erp_so_price_list',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoPriceList(id) {
  return request({
    url: `/api/demo/erp_so_price_list/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
