import request, { toPageData } from '@/utils/request'

// 核销明细接口：erp_ar_offset_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArOffsetItemList(params) {
  return request({
    url: '/api/demo/erp_ar_offset_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArOffsetItem(params) {
  return request({
    url: '/api/demo/erp_ar_offset_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArOffsetItemDetail(id) {
  return request({
    url: `/api/demo/erp_ar_offset_item/${id}`,
    method: 'get'
  })
}
export function createErpArOffsetItem(data) {
  return request({
    url: '/api/demo/erp_ar_offset_item',
    method: 'post',
    data
  })
}
export function updateErpArOffsetItem(id, data) {
  return request({
    url: '/api/demo/erp_ar_offset_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArOffsetItem(id) {
  return request({
    url: `/api/demo/erp_ar_offset_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
