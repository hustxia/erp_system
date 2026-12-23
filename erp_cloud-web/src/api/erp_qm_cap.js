import request, { toPageData } from '@/utils/request'

// 纠正预防措施接口：erp_qm_cap（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmCapList(params) {
  return request({
    url: '/api/demo/erp_qm_cap/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmCap(params) {
  return request({
    url: '/api/demo/erp_qm_cap/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmCapDetail(id) {
  return request({
    url: `/api/demo/erp_qm_cap/${id}`,
    method: 'get'
  })
}
export function createErpQmCap(data) {
  return request({
    url: '/api/demo/erp_qm_cap',
    method: 'post',
    data
  })
}
export function updateErpQmCap(id, data) {
  return request({
    url: '/api/demo/erp_qm_cap',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmCap(id) {
  return request({
    url: `/api/demo/erp_qm_cap/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
