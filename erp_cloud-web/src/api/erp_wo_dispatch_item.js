import request, { toPageData } from '@/utils/request'

// 派工明细接口：erp_wo_dispatch_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoDispatchItemList(params) {
  return request({
    url: '/api/demo/erp_wo_dispatch_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoDispatchItem(params) {
  return request({
    url: '/api/demo/erp_wo_dispatch_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoDispatchItemDetail(id) {
  return request({
    url: `/api/demo/erp_wo_dispatch_item/${id}`,
    method: 'get'
  })
}
export function createErpWoDispatchItem(data) {
  return request({
    url: '/api/demo/erp_wo_dispatch_item',
    method: 'post',
    data
  })
}
export function updateErpWoDispatchItem(id, data) {
  return request({
    url: '/api/demo/erp_wo_dispatch_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoDispatchItem(id) {
  return request({
    url: `/api/demo/erp_wo_dispatch_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
