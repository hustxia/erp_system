import request, { toPageData } from '@/utils/request'

// 设备购置接口：erp_em_purchase（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmPurchaseList(params) {
  return request({
    url: '/api/demo/erp_em_purchase/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmPurchase(params) {
  return request({
    url: '/api/demo/erp_em_purchase/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmPurchaseDetail(id) {
  return request({
    url: `/api/demo/erp_em_purchase/${id}`,
    method: 'get'
  })
}
export function createErpEmPurchase(data) {
  return request({
    url: '/api/demo/erp_em_purchase',
    method: 'post',
    data
  })
}
export function updateErpEmPurchase(id, data) {
  return request({
    url: '/api/demo/erp_em_purchase',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmPurchase(id) {
  return request({
    url: `/api/demo/erp_em_purchase/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
