import request, { toPageData } from '@/utils/request'

// 采购变更接口：erp_po_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoChangeList(params) {
  return request({
    url: '/api/demo/erp_po_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoChange(params) {
  return request({
    url: '/api/demo/erp_po_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoChangeDetail(id) {
  return request({
    url: `/api/demo/erp_po_change/${id}`,
    method: 'get'
  })
}
export function createErpPoChange(data) {
  return request({
    url: '/api/demo/erp_po_change',
    method: 'post',
    data
  })
}
export function updateErpPoChange(id, data) {
  return request({
    url: '/api/demo/erp_po_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoChange(id) {
  return request({
    url: `/api/demo/erp_po_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
