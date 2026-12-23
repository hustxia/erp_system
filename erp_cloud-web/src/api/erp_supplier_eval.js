import request, { toPageData } from '@/utils/request'

// 供应商评估接口：erp_supplier_eval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSupplierEvalList(params) {
  return request({
    url: '/api/demo/erp_supplier_eval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSupplierEval(params) {
  return request({
    url: '/api/demo/erp_supplier_eval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSupplierEvalDetail(id) {
  return request({
    url: `/api/demo/erp_supplier_eval/${id}`,
    method: 'get'
  })
}
export function createErpSupplierEval(data) {
  return request({
    url: '/api/demo/erp_supplier_eval',
    method: 'post',
    data
  })
}
export function updateErpSupplierEval(id, data) {
  return request({
    url: '/api/demo/erp_supplier_eval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSupplierEval(id) {
  return request({
    url: `/api/demo/erp_supplier_eval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
