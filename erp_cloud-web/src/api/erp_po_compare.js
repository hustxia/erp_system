import request, { toPageData } from '@/utils/request'

// 比价单接口：erp_po_compare（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoCompareList(params) {
  return request({
    url: '/api/demo/erp_po_compare/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoCompare(params) {
  return request({
    url: '/api/demo/erp_po_compare/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoCompareDetail(id) {
  return request({
    url: `/api/demo/erp_po_compare/${id}`,
    method: 'get'
  })
}
export function createErpPoCompare(data) {
  return request({
    url: '/api/demo/erp_po_compare',
    method: 'post',
    data
  })
}
export function updateErpPoCompare(id, data) {
  return request({
    url: '/api/demo/erp_po_compare',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoCompare(id) {
  return request({
    url: `/api/demo/erp_po_compare/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
