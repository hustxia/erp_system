import request, { toPageData } from '@/utils/request'

// 故障记录接口：erp_em_fault（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmFaultList(params) {
  return request({
    url: '/api/demo/erp_em_fault/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmFault(params) {
  return request({
    url: '/api/demo/erp_em_fault/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmFaultDetail(id) {
  return request({
    url: `/api/demo/erp_em_fault/${id}`,
    method: 'get'
  })
}
export function createErpEmFault(data) {
  return request({
    url: '/api/demo/erp_em_fault',
    method: 'post',
    data
  })
}
export function updateErpEmFault(id, data) {
  return request({
    url: '/api/demo/erp_em_fault',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmFault(id) {
  return request({
    url: `/api/demo/erp_em_fault/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
