import request, { toPageData } from '@/utils/request'

// 采购审批接口：erp_po_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoApprovalList(params) {
  return request({
    url: '/api/demo/erp_po_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoApproval(params) {
  return request({
    url: '/api/demo/erp_po_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_po_approval/${id}`,
    method: 'get'
  })
}
export function createErpPoApproval(data) {
  return request({
    url: '/api/demo/erp_po_approval',
    method: 'post',
    data
  })
}
export function updateErpPoApproval(id, data) {
  return request({
    url: '/api/demo/erp_po_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoApproval(id) {
  return request({
    url: `/api/demo/erp_po_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
