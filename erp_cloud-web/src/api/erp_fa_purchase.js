import request, { toPageData } from '@/utils/request'

// 资产购置接口：erp_fa_purchase（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaPurchaseList(params) {
  return request({
    url: '/api/demo/erp_fa_purchase/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaPurchase(params) {
  return request({
    url: '/api/demo/erp_fa_purchase/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaPurchaseDetail(id) {
  return request({
    url: `/api/demo/erp_fa_purchase/${id}`,
    method: 'get'
  })
}
export function createErpFaPurchase(data) {
  return request({
    url: '/api/demo/erp_fa_purchase',
    method: 'post',
    data
  })
}
export function updateErpFaPurchase(id, data) {
  return request({
    url: '/api/demo/erp_fa_purchase',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaPurchase(id) {
  return request({
    url: `/api/demo/erp_fa_purchase/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
