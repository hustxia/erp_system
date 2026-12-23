import request, { toPageData } from '@/utils/request'

// 库存分配接口：erp_inv_allocation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvAllocationList(params) {
  return request({
    url: '/api/demo/erp_inv_allocation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvAllocation(params) {
  return request({
    url: '/api/demo/erp_inv_allocation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvAllocationDetail(id) {
  return request({
    url: `/api/demo/erp_inv_allocation/${id}`,
    method: 'get'
  })
}
export function createErpInvAllocation(data) {
  return request({
    url: '/api/demo/erp_inv_allocation',
    method: 'post',
    data
  })
}
export function updateErpInvAllocation(id, data) {
  return request({
    url: '/api/demo/erp_inv_allocation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvAllocation(id) {
  return request({
    url: `/api/demo/erp_inv_allocation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
