import request, { toPageData } from '@/utils/request'

// 应收结账接口：erp_ar_period_close（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArPeriodCloseList(params) {
  return request({
    url: '/api/demo/erp_ar_period_close/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArPeriodClose(params) {
  return request({
    url: '/api/demo/erp_ar_period_close/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArPeriodCloseDetail(id) {
  return request({
    url: `/api/demo/erp_ar_period_close/${id}`,
    method: 'get'
  })
}
export function createErpArPeriodClose(data) {
  return request({
    url: '/api/demo/erp_ar_period_close',
    method: 'post',
    data
  })
}
export function updateErpArPeriodClose(id, data) {
  return request({
    url: '/api/demo/erp_ar_period_close',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArPeriodClose(id) {
  return request({
    url: `/api/demo/erp_ar_period_close/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
