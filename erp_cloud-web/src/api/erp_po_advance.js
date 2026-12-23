import request, { toPageData } from '@/utils/request'

// 采购预付接口：erp_po_advance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoAdvanceList(params) {
  return request({
    url: '/api/demo/erp_po_advance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoAdvance(params) {
  return request({
    url: '/api/demo/erp_po_advance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoAdvanceDetail(id) {
  return request({
    url: `/api/demo/erp_po_advance/${id}`,
    method: 'get'
  })
}
export function createErpPoAdvance(data) {
  return request({
    url: '/api/demo/erp_po_advance',
    method: 'post',
    data
  })
}
export function updateErpPoAdvance(id, data) {
  return request({
    url: '/api/demo/erp_po_advance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoAdvance(id) {
  return request({
    url: `/api/demo/erp_po_advance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
