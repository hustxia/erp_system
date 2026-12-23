import request, { toPageData } from '@/utils/request'

// 合同明细接口：erp_po_contract_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoContractItemList(params) {
  return request({
    url: '/api/demo/erp_po_contract_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoContractItem(params) {
  return request({
    url: '/api/demo/erp_po_contract_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoContractItemDetail(id) {
  return request({
    url: `/api/demo/erp_po_contract_item/${id}`,
    method: 'get'
  })
}
export function createErpPoContractItem(data) {
  return request({
    url: '/api/demo/erp_po_contract_item',
    method: 'post',
    data
  })
}
export function updateErpPoContractItem(id, data) {
  return request({
    url: '/api/demo/erp_po_contract_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoContractItem(id) {
  return request({
    url: `/api/demo/erp_po_contract_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
