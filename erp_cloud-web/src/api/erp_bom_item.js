import request, { toPageData } from '@/utils/request'

// BOM明细接口：erp_bom_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomItemList(params) {
  return request({
    url: '/api/demo/erp_bom_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomItem(params) {
  return request({
    url: '/api/demo/erp_bom_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomItemDetail(id) {
  return request({
    url: `/api/demo/erp_bom_item/${id}`,
    method: 'get'
  })
}
export function createErpBomItem(data) {
  return request({
    url: '/api/demo/erp_bom_item',
    method: 'post',
    data
  })
}
export function updateErpBomItem(id, data) {
  return request({
    url: '/api/demo/erp_bom_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomItem(id) {
  return request({
    url: `/api/demo/erp_bom_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
