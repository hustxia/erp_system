import request, { toPageData } from '@/utils/request'

// 物料审批接口：erp_item_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemApprovalList(params) {
  return request({
    url: '/api/demo/erp_item_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemApproval(params) {
  return request({
    url: '/api/demo/erp_item_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_item_approval/${id}`,
    method: 'get'
  })
}
export function createErpItemApproval(data) {
  return request({
    url: '/api/demo/erp_item_approval',
    method: 'post',
    data
  })
}
export function updateErpItemApproval(id, data) {
  return request({
    url: '/api/demo/erp_item_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemApproval(id) {
  return request({
    url: `/api/demo/erp_item_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
