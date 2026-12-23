import request, { toPageData } from '@/utils/request'

// 物料变更接口：erp_item_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemChangeList(params) {
  return request({
    url: '/api/demo/erp_item_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemChange(params) {
  return request({
    url: '/api/demo/erp_item_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemChangeDetail(id) {
  return request({
    url: `/api/demo/erp_item_change/${id}`,
    method: 'get'
  })
}
export function createErpItemChange(data) {
  return request({
    url: '/api/demo/erp_item_change',
    method: 'post',
    data
  })
}
export function updateErpItemChange(id, data) {
  return request({
    url: '/api/demo/erp_item_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemChange(id) {
  return request({
    url: `/api/demo/erp_item_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
