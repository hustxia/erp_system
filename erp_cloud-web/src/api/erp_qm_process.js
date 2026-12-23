import request, { toPageData } from '@/utils/request'

// 制程检验接口：erp_qm_process（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmProcessList(params) {
  return request({
    url: '/api/demo/erp_qm_process/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmProcess(params) {
  return request({
    url: '/api/demo/erp_qm_process/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmProcessDetail(id) {
  return request({
    url: `/api/demo/erp_qm_process/${id}`,
    method: 'get'
  })
}
export function createErpQmProcess(data) {
  return request({
    url: '/api/demo/erp_qm_process',
    method: 'post',
    data
  })
}
export function updateErpQmProcess(id, data) {
  return request({
    url: '/api/demo/erp_qm_process',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmProcess(id) {
  return request({
    url: `/api/demo/erp_qm_process/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
