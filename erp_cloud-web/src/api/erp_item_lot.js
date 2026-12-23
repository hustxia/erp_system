import request, { toPageData } from '@/utils/request'

// 物料批次规则接口：erp_item_lot（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemLotList(params) {
  return request({
    url: '/api/demo/erp_item_lot/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemLot(params) {
  return request({
    url: '/api/demo/erp_item_lot/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemLotDetail(id) {
  return request({
    url: `/api/demo/erp_item_lot/${id}`,
    method: 'get'
  })
}
export function createErpItemLot(data) {
  return request({
    url: '/api/demo/erp_item_lot',
    method: 'post',
    data
  })
}
export function updateErpItemLot(id, data) {
  return request({
    url: '/api/demo/erp_item_lot',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemLot(id) {
  return request({
    url: `/api/demo/erp_item_lot/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
