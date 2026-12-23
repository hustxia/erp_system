import request, { toPageData } from '@/utils/request'

// 资产盘点接口：erp_fa_inspection（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaInspectionList(params) {
  return request({
    url: '/api/demo/erp_fa_inspection/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaInspection(params) {
  return request({
    url: '/api/demo/erp_fa_inspection/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaInspectionDetail(id) {
  return request({
    url: `/api/demo/erp_fa_inspection/${id}`,
    method: 'get'
  })
}
export function createErpFaInspection(data) {
  return request({
    url: '/api/demo/erp_fa_inspection',
    method: 'post',
    data
  })
}
export function updateErpFaInspection(id, data) {
  return request({
    url: '/api/demo/erp_fa_inspection',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaInspection(id) {
  return request({
    url: `/api/demo/erp_fa_inspection/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
