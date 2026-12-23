import request, { toPageData } from '@/utils/request'

// 设备点检接口：erp_em_inspection（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmInspectionList(params) {
  return request({
    url: '/api/demo/erp_em_inspection/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmInspection(params) {
  return request({
    url: '/api/demo/erp_em_inspection/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmInspectionDetail(id) {
  return request({
    url: `/api/demo/erp_em_inspection/${id}`,
    method: 'get'
  })
}
export function createErpEmInspection(data) {
  return request({
    url: '/api/demo/erp_em_inspection',
    method: 'post',
    data
  })
}
export function updateErpEmInspection(id, data) {
  return request({
    url: '/api/demo/erp_em_inspection',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmInspection(id) {
  return request({
    url: `/api/demo/erp_em_inspection/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
