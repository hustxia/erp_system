import request, { toPageData } from '@/utils/request'

// 返工返修接口：erp_qm_rework（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmReworkList(params) {
  return request({
    url: '/api/demo/erp_qm_rework/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmRework(params) {
  return request({
    url: '/api/demo/erp_qm_rework/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmReworkDetail(id) {
  return request({
    url: `/api/demo/erp_qm_rework/${id}`,
    method: 'get'
  })
}
export function createErpQmRework(data) {
  return request({
    url: '/api/demo/erp_qm_rework',
    method: 'post',
    data
  })
}
export function updateErpQmRework(id, data) {
  return request({
    url: '/api/demo/erp_qm_rework',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmRework(id) {
  return request({
    url: `/api/demo/erp_qm_rework/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
