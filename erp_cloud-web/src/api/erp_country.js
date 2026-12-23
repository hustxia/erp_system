import request, { toPageData } from '@/utils/request'

// 国家地区接口：erp_country（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCountryList(params) {
  return request({
    url: '/api/demo/erp_country/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCountry(params) {
  return request({
    url: '/api/demo/erp_country/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCountryDetail(id) {
  return request({
    url: `/api/demo/erp_country/${id}`,
    method: 'get'
  })
}
export function createErpCountry(data) {
  return request({
    url: '/api/demo/erp_country',
    method: 'post',
    data
  })
}
export function updateErpCountry(id, data) {
  return request({
    url: '/api/demo/erp_country',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCountry(id) {
  return request({
    url: `/api/demo/erp_country/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
