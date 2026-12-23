import request, { toPageData } from '@/utils/request'

// 进度跟踪接口：erp_wo_progress（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoProgressList(params) {
  return request({
    url: '/api/demo/erp_wo_progress/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoProgress(params) {
  return request({
    url: '/api/demo/erp_wo_progress/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoProgressDetail(id) {
  return request({
    url: `/api/demo/erp_wo_progress/${id}`,
    method: 'get'
  })
}
export function createErpWoProgress(data) {
  return request({
    url: '/api/demo/erp_wo_progress',
    method: 'post',
    data
  })
}
export function updateErpWoProgress(id, data) {
  return request({
    url: '/api/demo/erp_wo_progress',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoProgress(id) {
  return request({
    url: `/api/demo/erp_wo_progress/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
