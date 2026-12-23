import request, { toPageData } from '@/utils/request'

// 检验明细接口：erp_wo_inspect_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoInspectItemList(params) {
  return request({
    url: '/api/demo/erp_wo_inspect_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoInspectItem(params) {
  return request({
    url: '/api/demo/erp_wo_inspect_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoInspectItemDetail(id) {
  return request({
    url: `/api/demo/erp_wo_inspect_item/${id}`,
    method: 'get'
  })
}
export function createErpWoInspectItem(data) {
  return request({
    url: '/api/demo/erp_wo_inspect_item',
    method: 'post',
    data
  })
}
export function updateErpWoInspectItem(id, data) {
  return request({
    url: '/api/demo/erp_wo_inspect_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoInspectItem(id) {
  return request({
    url: `/api/demo/erp_wo_inspect_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
