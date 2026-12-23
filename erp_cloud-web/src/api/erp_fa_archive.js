import request, { toPageData } from '@/utils/request'

// 资产归档接口：erp_fa_archive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaArchiveList(params) {
  return request({
    url: '/api/demo/erp_fa_archive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaArchive(params) {
  return request({
    url: '/api/demo/erp_fa_archive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaArchiveDetail(id) {
  return request({
    url: `/api/demo/erp_fa_archive/${id}`,
    method: 'get'
  })
}
export function createErpFaArchive(data) {
  return request({
    url: '/api/demo/erp_fa_archive',
    method: 'post',
    data
  })
}
export function updateErpFaArchive(id, data) {
  return request({
    url: '/api/demo/erp_fa_archive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaArchive(id) {
  return request({
    url: `/api/demo/erp_fa_archive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
