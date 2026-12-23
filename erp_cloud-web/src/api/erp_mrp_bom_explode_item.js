import request, { toPageData } from '@/utils/request'

// 展开明细接口：erp_mrp_bom_explode_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpBomExplodeItemList(params) {
  return request({
    url: '/api/demo/erp_mrp_bom_explode_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpBomExplodeItem(params) {
  return request({
    url: '/api/demo/erp_mrp_bom_explode_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpBomExplodeItemDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_bom_explode_item/${id}`,
    method: 'get'
  })
}
export function createErpMrpBomExplodeItem(data) {
  return request({
    url: '/api/demo/erp_mrp_bom_explode_item',
    method: 'post',
    data
  })
}
export function updateErpMrpBomExplodeItem(id, data) {
  return request({
    url: '/api/demo/erp_mrp_bom_explode_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpBomExplodeItem(id) {
  return request({
    url: `/api/demo/erp_mrp_bom_explode_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
