import request, { toPageData } from '@/utils/request'

// 班次记录接口：erp_wo_shift（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoShiftList(params) {
  return request({
    url: '/api/demo/erp_wo_shift/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoShift(params) {
  return request({
    url: '/api/demo/erp_wo_shift/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoShiftDetail(id) {
  return request({
    url: `/api/demo/erp_wo_shift/${id}`,
    method: 'get'
  })
}
export function createErpWoShift(data) {
  return request({
    url: '/api/demo/erp_wo_shift',
    method: 'post',
    data
  })
}
export function updateErpWoShift(id, data) {
  return request({
    url: '/api/demo/erp_wo_shift',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoShift(id) {
  return request({
    url: `/api/demo/erp_wo_shift/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
