import request, { toPageData } from '@/utils/request'

// 盘点明细接口：erp_fa_inspection_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaInspectionItemList(params) {
  return request({
    url: '/api/demo/erp_fa_inspection_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaInspectionItem(params) {
  return request({
    url: '/api/demo/erp_fa_inspection_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaInspectionItemDetail(id) {
  return request({
    url: `/api/demo/erp_fa_inspection_item/${id}`,
    method: 'get'
  })
}
export function createErpFaInspectionItem(data) {
  return request({
    url: '/api/demo/erp_fa_inspection_item',
    method: 'post',
    data
  })
}
export function updateErpFaInspectionItem(id, data) {
  return request({
    url: '/api/demo/erp_fa_inspection_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaInspectionItem(id) {
  return request({
    url: `/api/demo/erp_fa_inspection_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
