import request, { toPageData } from '@/utils/request'

// 抽样方案接口：erp_qm_sample（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmSampleList(params) {
  return request({
    url: '/api/demo/erp_qm_sample/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmSample(params) {
  return request({
    url: '/api/demo/erp_qm_sample/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmSampleDetail(id) {
  return request({
    url: `/api/demo/erp_qm_sample/${id}`,
    method: 'get'
  })
}
export function createErpQmSample(data) {
  return request({
    url: '/api/demo/erp_qm_sample',
    method: 'post',
    data
  })
}
export function updateErpQmSample(id, data) {
  return request({
    url: '/api/demo/erp_qm_sample',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmSample(id) {
  return request({
    url: `/api/demo/erp_qm_sample/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
