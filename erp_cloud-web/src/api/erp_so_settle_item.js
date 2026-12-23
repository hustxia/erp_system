import request, { toPageData } from '@/utils/request'

// 结算明细接口：erp_so_settle_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoSettleItemList(params) {
  return request({
    url: '/api/demo/erp_so_settle_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoSettleItem(params) {
  return request({
    url: '/api/demo/erp_so_settle_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoSettleItemDetail(id) {
  return request({
    url: `/api/demo/erp_so_settle_item/${id}`,
    method: 'get'
  })
}
export function createErpSoSettleItem(data) {
  return request({
    url: '/api/demo/erp_so_settle_item',
    method: 'post',
    data
  })
}
export function updateErpSoSettleItem(id, data) {
  return request({
    url: '/api/demo/erp_so_settle_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoSettleItem(id) {
  return request({
    url: `/api/demo/erp_so_settle_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
