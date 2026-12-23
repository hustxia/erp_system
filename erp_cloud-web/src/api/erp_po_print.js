import request, { toPageData } from '@/utils/request'

// 采购打印接口：erp_po_print（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoPrintList(params) {
  return request({
    url: '/api/demo/erp_po_print/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoPrint(params) {
  return request({
    url: '/api/demo/erp_po_print/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoPrintDetail(id) {
  return request({
    url: `/api/demo/erp_po_print/${id}`,
    method: 'get'
  })
}
export function createErpPoPrint(data) {
  return request({
    url: '/api/demo/erp_po_print',
    method: 'post',
    data
  })
}
export function updateErpPoPrint(id, data) {
  return request({
    url: '/api/demo/erp_po_print',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoPrint(id) {
  return request({
    url: `/api/demo/erp_po_print/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
