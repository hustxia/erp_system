import request, { toPageData } from '@/utils/request'

// 变更明细接口：erp_bom_change_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomChangeItemList(params) {
  return request({
    url: '/api/demo/erp_bom_change_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomChangeItem(params) {
  return request({
    url: '/api/demo/erp_bom_change_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomChangeItemDetail(id) {
  return request({
    url: `/api/demo/erp_bom_change_item/${id}`,
    method: 'get'
  })
}
export function createErpBomChangeItem(data) {
  return request({
    url: '/api/demo/erp_bom_change_item',
    method: 'post',
    data
  })
}
export function updateErpBomChangeItem(id, data) {
  return request({
    url: '/api/demo/erp_bom_change_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomChangeItem(id) {
  return request({
    url: `/api/demo/erp_bom_change_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
