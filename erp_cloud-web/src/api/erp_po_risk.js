import request, { toPageData } from '@/utils/request'

// 采购风险接口：erp_po_risk（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoRiskList(params) {
  return request({
    url: '/api/demo/erp_po_risk/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoRisk(params) {
  return request({
    url: '/api/demo/erp_po_risk/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoRiskDetail(id) {
  return request({
    url: `/api/demo/erp_po_risk/${id}`,
    method: 'get'
  })
}
export function createErpPoRisk(data) {
  return request({
    url: '/api/demo/erp_po_risk',
    method: 'post',
    data
  })
}
export function updateErpPoRisk(id, data) {
  return request({
    url: '/api/demo/erp_po_risk',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoRisk(id) {
  return request({
    url: `/api/demo/erp_po_risk/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
