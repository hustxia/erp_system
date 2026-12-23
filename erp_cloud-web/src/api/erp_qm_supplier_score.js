import request, { toPageData } from '@/utils/request'

// 供应商质量评分接口：erp_qm_supplier_score（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmSupplierScoreList(params) {
  return request({
    url: '/api/demo/erp_qm_supplier_score/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmSupplierScore(params) {
  return request({
    url: '/api/demo/erp_qm_supplier_score/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmSupplierScoreDetail(id) {
  return request({
    url: `/api/demo/erp_qm_supplier_score/${id}`,
    method: 'get'
  })
}
export function createErpQmSupplierScore(data) {
  return request({
    url: '/api/demo/erp_qm_supplier_score',
    method: 'post',
    data
  })
}
export function updateErpQmSupplierScore(id, data) {
  return request({
    url: '/api/demo/erp_qm_supplier_score',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmSupplierScore(id) {
  return request({
    url: `/api/demo/erp_qm_supplier_score/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
