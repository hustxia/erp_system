import request, { toPageData } from '@/utils/request'

// 量具档案接口：erp_qm_gauge（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmGaugeList(params) {
  return request({
    url: '/api/demo/erp_qm_gauge/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmGauge(params) {
  return request({
    url: '/api/demo/erp_qm_gauge/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmGaugeDetail(id) {
  return request({
    url: `/api/demo/erp_qm_gauge/${id}`,
    method: 'get'
  })
}
export function createErpQmGauge(data) {
  return request({
    url: '/api/demo/erp_qm_gauge',
    method: 'post',
    data
  })
}
export function updateErpQmGauge(id, data) {
  return request({
    url: '/api/demo/erp_qm_gauge',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmGauge(id) {
  return request({
    url: `/api/demo/erp_qm_gauge/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
