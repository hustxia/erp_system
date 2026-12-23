import request, { toPageData } from '@/utils/request'

// 工单下达接口：erp_wo_release（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoReleaseList(params) {
  return request({
    url: '/api/demo/erp_wo_release/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoRelease(params) {
  return request({
    url: '/api/demo/erp_wo_release/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoReleaseDetail(id) {
  return request({
    url: `/api/demo/erp_wo_release/${id}`,
    method: 'get'
  })
}
export function createErpWoRelease(data) {
  return request({
    url: '/api/demo/erp_wo_release',
    method: 'post',
    data
  })
}
export function updateErpWoRelease(id, data) {
  return request({
    url: '/api/demo/erp_wo_release',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoRelease(id) {
  return request({
    url: `/api/demo/erp_wo_release/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
