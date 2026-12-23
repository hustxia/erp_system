import request, { toPageData } from '@/utils/request'

// 班次档案接口：erp_shift（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpShiftList(params) {
  return request({
    url: '/api/demo/erp_shift/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpShift(params) {
  return request({
    url: '/api/demo/erp_shift/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpShiftDetail(id) {
  return request({
    url: `/api/demo/erp_shift/${id}`,
    method: 'get'
  })
}
export function createErpShift(data) {
  return request({
    url: '/api/demo/erp_shift',
    method: 'post',
    data
  })
}
export function updateErpShift(id, data) {
  return request({
    url: '/api/demo/erp_shift',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpShift(id) {
  return request({
    url: `/api/demo/erp_shift/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
