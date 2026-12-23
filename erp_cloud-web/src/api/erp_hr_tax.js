import request, { toPageData } from '@/utils/request'

// 个税申报接口：erp_hr_tax（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrTaxList(params) {
  return request({
    url: '/api/demo/erp_hr_tax/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrTax(params) {
  return request({
    url: '/api/demo/erp_hr_tax/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrTaxDetail(id) {
  return request({
    url: `/api/demo/erp_hr_tax/${id}`,
    method: 'get'
  })
}
export function createErpHrTax(data) {
  return request({
    url: '/api/demo/erp_hr_tax',
    method: 'post',
    data
  })
}
export function updateErpHrTax(id, data) {
  return request({
    url: '/api/demo/erp_hr_tax',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrTax(id) {
  return request({
    url: `/api/demo/erp_hr_tax/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
