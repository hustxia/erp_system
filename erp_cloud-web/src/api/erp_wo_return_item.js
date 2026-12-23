import request, { toPageData } from '@/utils/request'

// 退料明细接口：erp_wo_return_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoReturnItemList(params) {
  return request({
    url: '/api/demo/erp_wo_return_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoReturnItem(params) {
  return request({
    url: '/api/demo/erp_wo_return_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoReturnItemDetail(id) {
  return request({
    url: `/api/demo/erp_wo_return_item/${id}`,
    method: 'get'
  })
}
export function createErpWoReturnItem(data) {
  return request({
    url: '/api/demo/erp_wo_return_item',
    method: 'post',
    data
  })
}
export function updateErpWoReturnItem(id, data) {
  return request({
    url: '/api/demo/erp_wo_return_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoReturnItem(id) {
  return request({
    url: `/api/demo/erp_wo_return_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
