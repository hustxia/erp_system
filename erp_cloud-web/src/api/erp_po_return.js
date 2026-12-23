import request, { toPageData } from '@/utils/request'

// 采购退货接口：erp_po_return（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoReturnList(params) {
  return request({
    url: '/api/demo/erp_po_return/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoReturn(params) {
  return request({
    url: '/api/demo/erp_po_return/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoReturnDetail(id) {
  return request({
    url: `/api/demo/erp_po_return/${id}`,
    method: 'get'
  })
}
export function createErpPoReturn(data) {
  return request({
    url: '/api/demo/erp_po_return',
    method: 'post',
    data
  })
}
export function updateErpPoReturn(id, data) {
  return request({
    url: '/api/demo/erp_po_return',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoReturn(id) {
  return request({
    url: `/api/demo/erp_po_return/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
