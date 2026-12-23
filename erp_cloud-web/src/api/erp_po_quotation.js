import request, { toPageData } from '@/utils/request'

// 报价单接口：erp_po_quotation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoQuotationList(params) {
  return request({
    url: '/api/demo/erp_po_quotation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoQuotation(params) {
  return request({
    url: '/api/demo/erp_po_quotation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoQuotationDetail(id) {
  return request({
    url: `/api/demo/erp_po_quotation/${id}`,
    method: 'get'
  })
}
export function createErpPoQuotation(data) {
  return request({
    url: '/api/demo/erp_po_quotation',
    method: 'post',
    data
  })
}
export function updateErpPoQuotation(id, data) {
  return request({
    url: '/api/demo/erp_po_quotation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoQuotation(id) {
  return request({
    url: `/api/demo/erp_po_quotation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
