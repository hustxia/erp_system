import request, { toPageData } from '@/utils/request'

// 比价明细接口：erp_po_compare_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoCompareItemList(params) {
  return request({
    url: '/api/demo/erp_po_compare_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoCompareItem(params) {
  return request({
    url: '/api/demo/erp_po_compare_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoCompareItemDetail(id) {
  return request({
    url: `/api/demo/erp_po_compare_item/${id}`,
    method: 'get'
  })
}
export function createErpPoCompareItem(data) {
  return request({
    url: '/api/demo/erp_po_compare_item',
    method: 'post',
    data
  })
}
export function updateErpPoCompareItem(id, data) {
  return request({
    url: '/api/demo/erp_po_compare_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoCompareItem(id) {
  return request({
    url: `/api/demo/erp_po_compare_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
