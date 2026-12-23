import request, { toPageData } from '@/utils/request'

// 滞纳金接口：erp_ar_late_fee（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArLateFeeList(params) {
  return request({
    url: '/api/demo/erp_ar_late_fee/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArLateFee(params) {
  return request({
    url: '/api/demo/erp_ar_late_fee/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArLateFeeDetail(id) {
  return request({
    url: `/api/demo/erp_ar_late_fee/${id}`,
    method: 'get'
  })
}
export function createErpArLateFee(data) {
  return request({
    url: '/api/demo/erp_ar_late_fee',
    method: 'post',
    data
  })
}
export function updateErpArLateFee(id, data) {
  return request({
    url: '/api/demo/erp_ar_late_fee',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArLateFee(id) {
  return request({
    url: `/api/demo/erp_ar_late_fee/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
