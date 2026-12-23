import request, { toPageData } from '@/utils/request'

// 报价明细接口：erp_po_quotation_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoQuotationItemList(params) {
  return request({
    url: '/api/demo/erp_po_quotation_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoQuotationItem(params) {
  return request({
    url: '/api/demo/erp_po_quotation_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoQuotationItemDetail(id) {
  return request({
    url: `/api/demo/erp_po_quotation_item/${id}`,
    method: 'get'
  })
}
export function createErpPoQuotationItem(data) {
  return request({
    url: '/api/demo/erp_po_quotation_item',
    method: 'post',
    data
  })
}
export function updateErpPoQuotationItem(id, data) {
  return request({
    url: '/api/demo/erp_po_quotation_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoQuotationItem(id) {
  return request({
    url: `/api/demo/erp_po_quotation_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
