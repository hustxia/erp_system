import request, { toPageData } from '@/utils/request'

// 成品检验接口：erp_qm_final（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmFinalList(params) {
  return request({
    url: '/api/demo/erp_qm_final/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmFinal(params) {
  return request({
    url: '/api/demo/erp_qm_final/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmFinalDetail(id) {
  return request({
    url: `/api/demo/erp_qm_final/${id}`,
    method: 'get'
  })
}
export function createErpQmFinal(data) {
  return request({
    url: '/api/demo/erp_qm_final',
    method: 'post',
    data
  })
}
export function updateErpQmFinal(id, data) {
  return request({
    url: '/api/demo/erp_qm_final',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmFinal(id) {
  return request({
    url: `/api/demo/erp_qm_final/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
