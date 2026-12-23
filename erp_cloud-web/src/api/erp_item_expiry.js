import request, { toPageData } from '@/utils/request'

// 物料效期规则接口：erp_item_expiry（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemExpiryList(params) {
  return request({
    url: '/api/demo/erp_item_expiry/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemExpiry(params) {
  return request({
    url: '/api/demo/erp_item_expiry/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemExpiryDetail(id) {
  return request({
    url: `/api/demo/erp_item_expiry/${id}`,
    method: 'get'
  })
}
export function createErpItemExpiry(data) {
  return request({
    url: '/api/demo/erp_item_expiry',
    method: 'post',
    data
  })
}
export function updateErpItemExpiry(id, data) {
  return request({
    url: '/api/demo/erp_item_expiry',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemExpiry(id) {
  return request({
    url: `/api/demo/erp_item_expiry/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
