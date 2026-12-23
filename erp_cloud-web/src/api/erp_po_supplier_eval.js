import request, { toPageData } from '@/utils/request'

// 供应商评估接口：erp_po_supplier_eval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoSupplierEvalList(params) {
  return request({
    url: '/api/demo/erp_po_supplier_eval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoSupplierEval(params) {
  return request({
    url: '/api/demo/erp_po_supplier_eval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoSupplierEvalDetail(id) {
  return request({
    url: `/api/demo/erp_po_supplier_eval/${id}`,
    method: 'get'
  })
}
export function createErpPoSupplierEval(data) {
  return request({
    url: '/api/demo/erp_po_supplier_eval',
    method: 'post',
    data
  })
}
export function updateErpPoSupplierEval(id, data) {
  return request({
    url: '/api/demo/erp_po_supplier_eval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoSupplierEval(id) {
  return request({
    url: `/api/demo/erp_po_supplier_eval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
