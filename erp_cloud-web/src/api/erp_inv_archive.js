import request, { toPageData } from '@/utils/request'

// 库存归档接口：erp_inv_archive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvArchiveList(params) {
  return request({
    url: '/api/demo/erp_inv_archive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvArchive(params) {
  return request({
    url: '/api/demo/erp_inv_archive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvArchiveDetail(id) {
  return request({
    url: `/api/demo/erp_inv_archive/${id}`,
    method: 'get'
  })
}
export function createErpInvArchive(data) {
  return request({
    url: '/api/demo/erp_inv_archive',
    method: 'post',
    data
  })
}
export function updateErpInvArchive(id, data) {
  return request({
    url: '/api/demo/erp_inv_archive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvArchive(id) {
  return request({
    url: `/api/demo/erp_inv_archive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
