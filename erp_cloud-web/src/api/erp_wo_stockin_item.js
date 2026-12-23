import request, { toPageData } from '@/utils/request'

// 入库明细接口：erp_wo_stockin_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoStockinItemList(params) {
  return request({
    url: '/api/demo/erp_wo_stockin_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoStockinItem(params) {
  return request({
    url: '/api/demo/erp_wo_stockin_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoStockinItemDetail(id) {
  return request({
    url: `/api/demo/erp_wo_stockin_item/${id}`,
    method: 'get'
  })
}
export function createErpWoStockinItem(data) {
  return request({
    url: '/api/demo/erp_wo_stockin_item',
    method: 'post',
    data
  })
}
export function updateErpWoStockinItem(id, data) {
  return request({
    url: '/api/demo/erp_wo_stockin_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoStockinItem(id) {
  return request({
    url: `/api/demo/erp_wo_stockin_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
