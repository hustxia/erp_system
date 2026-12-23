import request, { toPageData } from '@/utils/request'

// 询价明细接口：erp_po_rfq_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoRfqItemList(params) {
  return request({
    url: '/api/demo/erp_po_rfq_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoRfqItem(params) {
  return request({
    url: '/api/demo/erp_po_rfq_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoRfqItemDetail(id) {
  return request({
    url: `/api/demo/erp_po_rfq_item/${id}`,
    method: 'get'
  })
}
export function createErpPoRfqItem(data) {
  return request({
    url: '/api/demo/erp_po_rfq_item',
    method: 'post',
    data
  })
}
export function updateErpPoRfqItem(id, data) {
  return request({
    url: '/api/demo/erp_po_rfq_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoRfqItem(id) {
  return request({
    url: `/api/demo/erp_po_rfq_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
