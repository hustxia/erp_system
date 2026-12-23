import request, { toPageData } from '@/utils/request'

// 展开明细接口：erp_bom_explosion_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomExplosionItemList(params) {
  return request({
    url: '/api/demo/erp_bom_explosion_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomExplosionItem(params) {
  return request({
    url: '/api/demo/erp_bom_explosion_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomExplosionItemDetail(id) {
  return request({
    url: `/api/demo/erp_bom_explosion_item/${id}`,
    method: 'get'
  })
}
export function createErpBomExplosionItem(data) {
  return request({
    url: '/api/demo/erp_bom_explosion_item',
    method: 'post',
    data
  })
}
export function updateErpBomExplosionItem(id, data) {
  return request({
    url: '/api/demo/erp_bom_explosion_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomExplosionItem(id) {
  return request({
    url: `/api/demo/erp_bom_explosion_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
