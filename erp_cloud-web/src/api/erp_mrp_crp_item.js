import request, { toPageData } from '@/utils/request'

// 能力明细接口：erp_mrp_crp_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpCrpItemList(params) {
  return request({
    url: '/api/demo/erp_mrp_crp_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpCrpItem(params) {
  return request({
    url: '/api/demo/erp_mrp_crp_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpCrpItemDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_crp_item/${id}`,
    method: 'get'
  })
}
export function createErpMrpCrpItem(data) {
  return request({
    url: '/api/demo/erp_mrp_crp_item',
    method: 'post',
    data
  })
}
export function updateErpMrpCrpItem(id, data) {
  return request({
    url: '/api/demo/erp_mrp_crp_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpCrpItem(id) {
  return request({
    url: `/api/demo/erp_mrp_crp_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
