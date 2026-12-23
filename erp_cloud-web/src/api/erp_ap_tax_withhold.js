import request, { toPageData } from '@/utils/request'

// 预扣税接口：erp_ap_tax_withhold（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApTaxWithholdList(params) {
  return request({
    url: '/api/demo/erp_ap_tax_withhold/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApTaxWithhold(params) {
  return request({
    url: '/api/demo/erp_ap_tax_withhold/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApTaxWithholdDetail(id) {
  return request({
    url: `/api/demo/erp_ap_tax_withhold/${id}`,
    method: 'get'
  })
}
export function createErpApTaxWithhold(data) {
  return request({
    url: '/api/demo/erp_ap_tax_withhold',
    method: 'post',
    data
  })
}
export function updateErpApTaxWithhold(id, data) {
  return request({
    url: '/api/demo/erp_ap_tax_withhold',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApTaxWithhold(id) {
  return request({
    url: `/api/demo/erp_ap_tax_withhold/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
