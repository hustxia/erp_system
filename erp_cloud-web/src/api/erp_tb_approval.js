import request, { toPageData } from '@/utils/request'

// 资金审批接口：erp_tb_approval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbApprovalList(params) {
  return request({
    url: '/api/demo/erp_tb_approval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbApproval(params) {
  return request({
    url: '/api/demo/erp_tb_approval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbApprovalDetail(id) {
  return request({
    url: `/api/demo/erp_tb_approval/${id}`,
    method: 'get'
  })
}
export function createErpTbApproval(data) {
  return request({
    url: '/api/demo/erp_tb_approval',
    method: 'post',
    data
  })
}
export function updateErpTbApproval(id, data) {
  return request({
    url: '/api/demo/erp_tb_approval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbApproval(id) {
  return request({
    url: `/api/demo/erp_tb_approval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
