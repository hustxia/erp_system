import request, { toPageData } from '@/utils/request'

// 销售价格接口：erp_so_price（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoPriceList(params) {
  return request({
    url: '/api/demo/erp_so_price/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoPrice(params) {
  return request({
    url: '/api/demo/erp_so_price/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoPriceDetail(id) {
  return request({
    url: `/api/demo/erp_so_price/${id}`,
    method: 'get'
  })
}
export function createErpSoPrice(data) {
  return request({
    url: '/api/demo/erp_so_price',
    method: 'post',
    data
  })
}
export function updateErpSoPrice(id, data) {
  return request({
    url: '/api/demo/erp_so_price',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoPrice(id) {
  return request({
    url: `/api/demo/erp_so_price/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
