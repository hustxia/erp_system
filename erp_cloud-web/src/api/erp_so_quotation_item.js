import request, { toPageData } from '@/utils/request'

// 报价明细接口：erp_so_quotation_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoQuotationItemList(params) {
  return request({
    url: '/api/demo/erp_so_quotation_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoQuotationItem(params) {
  return request({
    url: '/api/demo/erp_so_quotation_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoQuotationItemDetail(id) {
  return request({
    url: `/api/demo/erp_so_quotation_item/${id}`,
    method: 'get'
  })
}
export function createErpSoQuotationItem(data) {
  return request({
    url: '/api/demo/erp_so_quotation_item',
    method: 'post',
    data
  })
}
export function updateErpSoQuotationItem(id, data) {
  return request({
    url: '/api/demo/erp_so_quotation_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoQuotationItem(id) {
  return request({
    url: `/api/demo/erp_so_quotation_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
