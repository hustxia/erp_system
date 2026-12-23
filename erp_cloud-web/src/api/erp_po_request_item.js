import request, { toPageData } from '@/utils/request'

// 申请明细接口：erp_po_request_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoRequestItemList(params) {
  return request({
    url: '/api/demo/erp_po_request_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoRequestItem(params) {
  return request({
    url: '/api/demo/erp_po_request_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoRequestItemDetail(id) {
  return request({
    url: `/api/demo/erp_po_request_item/${id}`,
    method: 'get'
  })
}
export function createErpPoRequestItem(data) {
  return request({
    url: '/api/demo/erp_po_request_item',
    method: 'post',
    data
  })
}
export function updateErpPoRequestItem(id, data) {
  return request({
    url: '/api/demo/erp_po_request_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoRequestItem(id) {
  return request({
    url: `/api/demo/erp_po_request_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
