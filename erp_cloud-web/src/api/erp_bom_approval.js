import request, { toPageData } from '@/utils/request'

// BOM审批接口：erp_bom_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomApprovalList(params) {
  return request({
    url: '/api/demo/erp_bom_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomApproval(params) {
  return request({
    url: '/api/demo/erp_bom_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_bom_approval/${id}`,
    method: 'get'
  })
}
export function createErpBomApproval(data) {
  return request({
    url: '/api/demo/erp_bom_approval',
    method: 'post',
    data
  })
}
export function updateErpBomApproval(id, data) {
  return request({
    url: '/api/demo/erp_bom_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomApproval(id) {
  return request({
    url: `/api/demo/erp_bom_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
