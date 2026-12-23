import request, { toPageData } from '@/utils/request'

// 计划归档接口：erp_mrp_archive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpArchiveList(params) {
  return request({
    url: '/api/demo/erp_mrp_archive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpArchive(params) {
  return request({
    url: '/api/demo/erp_mrp_archive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpArchiveDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_archive/${id}`,
    method: 'get'
  })
}
export function createErpMrpArchive(data) {
  return request({
    url: '/api/demo/erp_mrp_archive',
    method: 'post',
    data
  })
}
export function updateErpMrpArchive(id, data) {
  return request({
    url: '/api/demo/erp_mrp_archive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpArchive(id) {
  return request({
    url: `/api/demo/erp_mrp_archive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
