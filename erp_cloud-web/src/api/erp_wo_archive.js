import request, { toPageData } from '@/utils/request'

// 工单归档接口：erp_wo_archive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoArchiveList(params) {
  return request({
    url: '/api/demo/erp_wo_archive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoArchive(params) {
  return request({
    url: '/api/demo/erp_wo_archive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoArchiveDetail(id) {
  return request({
    url: `/api/demo/erp_wo_archive/${id}`,
    method: 'get'
  })
}
export function createErpWoArchive(data) {
  return request({
    url: '/api/demo/erp_wo_archive',
    method: 'post',
    data
  })
}
export function updateErpWoArchive(id, data) {
  return request({
    url: '/api/demo/erp_wo_archive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoArchive(id) {
  return request({
    url: `/api/demo/erp_wo_archive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
