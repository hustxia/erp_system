import request, { toPageData } from '@/utils/request'

// 结算明细接口：erp_po_settle_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoSettleItemList(params) {
  return request({
    url: '/api/demo/erp_po_settle_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoSettleItem(params) {
  return request({
    url: '/api/demo/erp_po_settle_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoSettleItemDetail(id) {
  return request({
    url: `/api/demo/erp_po_settle_item/${id}`,
    method: 'get'
  })
}
export function createErpPoSettleItem(data) {
  return request({
    url: '/api/demo/erp_po_settle_item',
    method: 'post',
    data
  })
}
export function updateErpPoSettleItem(id, data) {
  return request({
    url: '/api/demo/erp_po_settle_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoSettleItem(id) {
  return request({
    url: `/api/demo/erp_po_settle_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
