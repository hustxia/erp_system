import request, { toPageData } from '@/utils/request'

// 质量标准接口：erp_qm_standard（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmStandardList(params) {
  return request({
    url: '/api/demo/erp_qm_standard/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmStandard(params) {
  return request({
    url: '/api/demo/erp_qm_standard/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmStandardDetail(id) {
  return request({
    url: `/api/demo/erp_qm_standard/${id}`,
    method: 'get'
  })
}
export function createErpQmStandard(data) {
  return request({
    url: '/api/demo/erp_qm_standard',
    method: 'post',
    data
  })
}
export function updateErpQmStandard(id, data) {
  return request({
    url: '/api/demo/erp_qm_standard',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmStandard(id) {
  return request({
    url: `/api/demo/erp_qm_standard/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
