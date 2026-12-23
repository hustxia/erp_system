import request, { toPageData } from '@/utils/request'

// 委外工单接口：erp_wo_subcontract（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoSubcontractList(params) {
  return request({
    url: '/api/demo/erp_wo_subcontract/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoSubcontract(params) {
  return request({
    url: '/api/demo/erp_wo_subcontract/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoSubcontractDetail(id) {
  return request({
    url: `/api/demo/erp_wo_subcontract/${id}`,
    method: 'get'
  })
}
export function createErpWoSubcontract(data) {
  return request({
    url: '/api/demo/erp_wo_subcontract',
    method: 'post',
    data
  })
}
export function updateErpWoSubcontract(id, data) {
  return request({
    url: '/api/demo/erp_wo_subcontract',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoSubcontract(id) {
  return request({
    url: `/api/demo/erp_wo_subcontract/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
