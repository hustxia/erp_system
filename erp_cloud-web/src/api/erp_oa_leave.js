import request, { toPageData } from '@/utils/request'

// 请假申请接口：erp_oa_leave（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaLeaveList(params) {
  return request({
    url: '/api/demo/erp_oa_leave/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaLeave(params) {
  return request({
    url: '/api/demo/erp_oa_leave/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaLeaveDetail(id) {
  return request({
    url: `/api/demo/erp_oa_leave/${id}`,
    method: 'get'
  })
}
export function createErpOaLeave(data) {
  return request({
    url: '/api/demo/erp_oa_leave',
    method: 'post',
    data
  })
}
export function updateErpOaLeave(id, data) {
  return request({
    url: '/api/demo/erp_oa_leave',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaLeave(id) {
  return request({
    url: `/api/demo/erp_oa_leave/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
