import request, { toPageData } from '@/utils/request'

// 销售报价接口：erp_so_quotation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoQuotationList(params) {
  return request({
    url: '/api/demo/erp_so_quotation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoQuotation(params) {
  return request({
    url: '/api/demo/erp_so_quotation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoQuotationDetail(id) {
  return request({
    url: `/api/demo/erp_so_quotation/${id}`,
    method: 'get'
  })
}
export function createErpSoQuotation(data) {
  return request({
    url: '/api/demo/erp_so_quotation',
    method: 'post',
    data
  })
}
export function updateErpSoQuotation(id, data) {
  return request({
    url: '/api/demo/erp_so_quotation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoQuotation(id) {
  return request({
    url: `/api/demo/erp_so_quotation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
