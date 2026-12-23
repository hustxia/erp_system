import request, { toPageData } from '@/utils/request'

// 移库单接口：erp_wms_move（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsMoveList(params) {
  return request({
    url: '/api/demo/erp_wms_move/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsMove(params) {
  return request({
    url: '/api/demo/erp_wms_move/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsMoveDetail(id) {
  return request({
    url: `/api/demo/erp_wms_move/${id}`,
    method: 'get'
  })
}
export function createErpWmsMove(data) {
  return request({
    url: '/api/demo/erp_wms_move',
    method: 'post',
    data
  })
}
export function updateErpWmsMove(id, data) {
  return request({
    url: '/api/demo/erp_wms_move',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsMove(id) {
  return request({
    url: `/api/demo/erp_wms_move/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
