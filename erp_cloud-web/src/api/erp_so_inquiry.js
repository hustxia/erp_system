import request, { toPageData } from '@/utils/request'

// 销售询价接口：erp_so_inquiry（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoInquiryList(params) {
  return request({
    url: '/api/demo/erp_so_inquiry/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoInquiry(params) {
  return request({
    url: '/api/demo/erp_so_inquiry/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoInquiryDetail(id) {
  return request({
    url: `/api/demo/erp_so_inquiry/${id}`,
    method: 'get'
  })
}
export function createErpSoInquiry(data) {
  return request({
    url: '/api/demo/erp_so_inquiry',
    method: 'post',
    data
  })
}
export function updateErpSoInquiry(id, data) {
  return request({
    url: '/api/demo/erp_so_inquiry',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoInquiry(id) {
  return request({
    url: `/api/demo/erp_so_inquiry/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
