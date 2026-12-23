import request, { toPageData } from '@/utils/request'

// 目标明细接口：erp_so_target_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoTargetItemList(params) {
  return request({
    url: '/api/demo/erp_so_target_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoTargetItem(params) {
  return request({
    url: '/api/demo/erp_so_target_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoTargetItemDetail(id) {
  return request({
    url: `/api/demo/erp_so_target_item/${id}`,
    method: 'get'
  })
}
export function createErpSoTargetItem(data) {
  return request({
    url: '/api/demo/erp_so_target_item',
    method: 'post',
    data
  })
}
export function updateErpSoTargetItem(id, data) {
  return request({
    url: '/api/demo/erp_so_target_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoTargetItem(id) {
  return request({
    url: `/api/demo/erp_so_target_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
