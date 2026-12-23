import request, { toPageData } from '@/utils/request'

// 出货检验接口：erp_qm_shipping（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmShippingList(params) {
  return request({
    url: '/api/demo/erp_qm_shipping/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmShipping(params) {
  return request({
    url: '/api/demo/erp_qm_shipping/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmShippingDetail(id) {
  return request({
    url: `/api/demo/erp_qm_shipping/${id}`,
    method: 'get'
  })
}
export function createErpQmShipping(data) {
  return request({
    url: '/api/demo/erp_qm_shipping',
    method: 'post',
    data
  })
}
export function updateErpQmShipping(id, data) {
  return request({
    url: '/api/demo/erp_qm_shipping',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmShipping(id) {
  return request({
    url: `/api/demo/erp_qm_shipping/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
