import request, { toPageData } from '@/utils/request'

// 质检明细接口：erp_po_quality_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoQualityItemList(params) {
  return request({
    url: '/api/demo/erp_po_quality_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoQualityItem(params) {
  return request({
    url: '/api/demo/erp_po_quality_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoQualityItemDetail(id) {
  return request({
    url: `/api/demo/erp_po_quality_item/${id}`,
    method: 'get'
  })
}
export function createErpPoQualityItem(data) {
  return request({
    url: '/api/demo/erp_po_quality_item',
    method: 'post',
    data
  })
}
export function updateErpPoQualityItem(id, data) {
  return request({
    url: '/api/demo/erp_po_quality_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoQualityItem(id) {
  return request({
    url: `/api/demo/erp_po_quality_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
