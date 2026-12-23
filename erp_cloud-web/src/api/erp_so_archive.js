import request, { toPageData } from '@/utils/request'

// 销售归档接口：erp_so_archive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoArchiveList(params) {
  return request({
    url: '/api/demo/erp_so_archive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoArchive(params) {
  return request({
    url: '/api/demo/erp_so_archive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoArchiveDetail(id) {
  return request({
    url: `/api/demo/erp_so_archive/${id}`,
    method: 'get'
  })
}
export function createErpSoArchive(data) {
  return request({
    url: '/api/demo/erp_so_archive',
    method: 'post',
    data
  })
}
export function updateErpSoArchive(id, data) {
  return request({
    url: '/api/demo/erp_so_archive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoArchive(id) {
  return request({
    url: `/api/demo/erp_so_archive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
