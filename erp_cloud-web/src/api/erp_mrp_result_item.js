import request, { toPageData } from '@/utils/request'

// 结果明细接口：erp_mrp_result_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpResultItemList(params) {
  return request({
    url: '/api/demo/erp_mrp_result_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpResultItem(params) {
  return request({
    url: '/api/demo/erp_mrp_result_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpResultItemDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_result_item/${id}`,
    method: 'get'
  })
}
export function createErpMrpResultItem(data) {
  return request({
    url: '/api/demo/erp_mrp_result_item',
    method: 'post',
    data
  })
}
export function updateErpMrpResultItem(id, data) {
  return request({
    url: '/api/demo/erp_mrp_result_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpResultItem(id) {
  return request({
    url: `/api/demo/erp_mrp_result_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
