import request, { toPageData } from '@/utils/request'

// 工单审批接口：erp_wo_approve（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoApproveList(params) {
  return request({
    url: '/api/demo/erp_wo_approve/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoApprove(params) {
  return request({
    url: '/api/demo/erp_wo_approve/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoApproveDetail(id) {
  return request({
    url: `/api/demo/erp_wo_approve/${id}`,
    method: 'get'
  })
}
export function createErpWoApprove(data) {
  return request({
    url: '/api/demo/erp_wo_approve',
    method: 'post',
    data
  })
}
export function updateErpWoApprove(id, data) {
  return request({
    url: '/api/demo/erp_wo_approve',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoApprove(id) {
  return request({
    url: `/api/demo/erp_wo_approve/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
