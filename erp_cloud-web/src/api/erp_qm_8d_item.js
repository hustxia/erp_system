import request, { toPageData } from '@/utils/request'

// 8D措施接口：erp_qm_8d_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQm8dItemList(params) {
  return request({
    url: '/api/demo/erp_qm_8d_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQm8dItem(params) {
  return request({
    url: '/api/demo/erp_qm_8d_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQm8dItemDetail(id) {
  return request({
    url: `/api/demo/erp_qm_8d_item/${id}`,
    method: 'get'
  })
}
export function createErpQm8dItem(data) {
  return request({
    url: '/api/demo/erp_qm_8d_item',
    method: 'post',
    data
  })
}
export function updateErpQm8dItem(id, data) {
  return request({
    url: '/api/demo/erp_qm_8d_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQm8dItem(id) {
  return request({
    url: `/api/demo/erp_qm_8d_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
