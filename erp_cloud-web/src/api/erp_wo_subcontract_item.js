import request, { toPageData } from '@/utils/request'

// 委外明细接口：erp_wo_subcontract_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoSubcontractItemList(params) {
  return request({
    url: '/api/demo/erp_wo_subcontract_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoSubcontractItem(params) {
  return request({
    url: '/api/demo/erp_wo_subcontract_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoSubcontractItemDetail(id) {
  return request({
    url: `/api/demo/erp_wo_subcontract_item/${id}`,
    method: 'get'
  })
}
export function createErpWoSubcontractItem(data) {
  return request({
    url: '/api/demo/erp_wo_subcontract_item',
    method: 'post',
    data
  })
}
export function updateErpWoSubcontractItem(id, data) {
  return request({
    url: '/api/demo/erp_wo_subcontract_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoSubcontractItem(id) {
  return request({
    url: `/api/demo/erp_wo_subcontract_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
