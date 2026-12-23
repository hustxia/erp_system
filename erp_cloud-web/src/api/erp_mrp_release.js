import request, { toPageData } from '@/utils/request'

// 计划下达接口：erp_mrp_release（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpReleaseList(params) {
  return request({
    url: '/api/demo/erp_mrp_release/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpRelease(params) {
  return request({
    url: '/api/demo/erp_mrp_release/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpReleaseDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_release/${id}`,
    method: 'get'
  })
}
export function createErpMrpRelease(data) {
  return request({
    url: '/api/demo/erp_mrp_release',
    method: 'post',
    data
  })
}
export function updateErpMrpRelease(id, data) {
  return request({
    url: '/api/demo/erp_mrp_release',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpRelease(id) {
  return request({
    url: `/api/demo/erp_mrp_release/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
