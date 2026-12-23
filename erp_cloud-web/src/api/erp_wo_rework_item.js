import request, { toPageData } from '@/utils/request'

// 返工明细接口：erp_wo_rework_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoReworkItemList(params) {
  return request({
    url: '/api/demo/erp_wo_rework_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoReworkItem(params) {
  return request({
    url: '/api/demo/erp_wo_rework_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoReworkItemDetail(id) {
  return request({
    url: `/api/demo/erp_wo_rework_item/${id}`,
    method: 'get'
  })
}
export function createErpWoReworkItem(data) {
  return request({
    url: '/api/demo/erp_wo_rework_item',
    method: 'post',
    data
  })
}
export function updateErpWoReworkItem(id, data) {
  return request({
    url: '/api/demo/erp_wo_rework_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoReworkItem(id) {
  return request({
    url: `/api/demo/erp_wo_rework_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
