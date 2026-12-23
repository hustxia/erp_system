import request, { toPageData } from '@/utils/request'

// 采购归档接口：erp_po_archive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoArchiveList(params) {
  return request({
    url: '/api/demo/erp_po_archive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoArchive(params) {
  return request({
    url: '/api/demo/erp_po_archive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoArchiveDetail(id) {
  return request({
    url: `/api/demo/erp_po_archive/${id}`,
    method: 'get'
  })
}
export function createErpPoArchive(data) {
  return request({
    url: '/api/demo/erp_po_archive',
    method: 'post',
    data
  })
}
export function updateErpPoArchive(id, data) {
  return request({
    url: '/api/demo/erp_po_archive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoArchive(id) {
  return request({
    url: `/api/demo/erp_po_archive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
