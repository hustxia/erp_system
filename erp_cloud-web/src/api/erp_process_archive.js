import request, { toPageData } from '@/utils/request'

// 工艺归档接口：erp_process_archive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProcessArchiveList(params) {
  return request({
    url: '/api/demo/erp_process_archive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProcessArchive(params) {
  return request({
    url: '/api/demo/erp_process_archive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProcessArchiveDetail(id) {
  return request({
    url: `/api/demo/erp_process_archive/${id}`,
    method: 'get'
  })
}
export function createErpProcessArchive(data) {
  return request({
    url: '/api/demo/erp_process_archive',
    method: 'post',
    data
  })
}
export function updateErpProcessArchive(id, data) {
  return request({
    url: '/api/demo/erp_process_archive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProcessArchive(id) {
  return request({
    url: `/api/demo/erp_process_archive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
