import request, { toPageData } from '@/utils/request'

// 让步接收接口：erp_qm_concession（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmConcessionList(params) {
  return request({
    url: '/api/demo/erp_qm_concession/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmConcession(params) {
  return request({
    url: '/api/demo/erp_qm_concession/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmConcessionDetail(id) {
  return request({
    url: `/api/demo/erp_qm_concession/${id}`,
    method: 'get'
  })
}
export function createErpQmConcession(data) {
  return request({
    url: '/api/demo/erp_qm_concession',
    method: 'post',
    data
  })
}
export function updateErpQmConcession(id, data) {
  return request({
    url: '/api/demo/erp_qm_concession',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmConcession(id) {
  return request({
    url: `/api/demo/erp_qm_concession/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
