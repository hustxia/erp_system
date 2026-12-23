import request, { toPageData } from '@/utils/request'

// 质量目标接口：erp_qm_quality_target（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmQualityTargetList(params) {
  return request({
    url: '/api/demo/erp_qm_quality_target/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmQualityTarget(params) {
  return request({
    url: '/api/demo/erp_qm_quality_target/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmQualityTargetDetail(id) {
  return request({
    url: `/api/demo/erp_qm_quality_target/${id}`,
    method: 'get'
  })
}
export function createErpQmQualityTarget(data) {
  return request({
    url: '/api/demo/erp_qm_quality_target',
    method: 'post',
    data
  })
}
export function updateErpQmQualityTarget(id, data) {
  return request({
    url: '/api/demo/erp_qm_quality_target',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmQualityTarget(id) {
  return request({
    url: `/api/demo/erp_qm_quality_target/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
