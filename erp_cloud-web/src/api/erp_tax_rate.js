import request, { toPageData } from '@/utils/request'

// 税率表接口：erp_tax_rate（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTaxRateList(params) {
  return request({
    url: '/api/demo/erp_tax_rate/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTaxRate(params) {
  return request({
    url: '/api/demo/erp_tax_rate/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTaxRateDetail(id) {
  return request({
    url: `/api/demo/erp_tax_rate/${id}`,
    method: 'get'
  })
}
export function createErpTaxRate(data) {
  return request({
    url: '/api/demo/erp_tax_rate',
    method: 'post',
    data
  })
}
export function updateErpTaxRate(id, data) {
  return request({
    url: '/api/demo/erp_tax_rate',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTaxRate(id) {
  return request({
    url: `/api/demo/erp_tax_rate/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
