import request, { toPageData } from '@/utils/request'

// 人事档案接口：erp_hr_archive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrArchiveList(params) {
  return request({
    url: '/api/demo/erp_hr_archive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrArchive(params) {
  return request({
    url: '/api/demo/erp_hr_archive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrArchiveDetail(id) {
  return request({
    url: `/api/demo/erp_hr_archive/${id}`,
    method: 'get'
  })
}
export function createErpHrArchive(data) {
  return request({
    url: '/api/demo/erp_hr_archive',
    method: 'post',
    data
  })
}
export function updateErpHrArchive(id, data) {
  return request({
    url: '/api/demo/erp_hr_archive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrArchive(id) {
  return request({
    url: `/api/demo/erp_hr_archive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
