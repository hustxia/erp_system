import request, { toPageData } from '@/utils/request'

// 来料检验接口：erp_qm_incoming（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmIncomingList(params) {
  return request({
    url: '/api/demo/erp_qm_incoming/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmIncoming(params) {
  return request({
    url: '/api/demo/erp_qm_incoming/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmIncomingDetail(id) {
  return request({
    url: `/api/demo/erp_qm_incoming/${id}`,
    method: 'get'
  })
}
export function createErpQmIncoming(data) {
  return request({
    url: '/api/demo/erp_qm_incoming',
    method: 'post',
    data
  })
}
export function updateErpQmIncoming(id, data) {
  return request({
    url: '/api/demo/erp_qm_incoming',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmIncoming(id) {
  return request({
    url: `/api/demo/erp_qm_incoming/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
