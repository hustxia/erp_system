import request, { toPageData } from '@/utils/request'

// 检验单接口：erp_qm_inspection（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmInspectionList(params) {
  return request({
    url: '/api/demo/erp_qm_inspection/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmInspection(params) {
  return request({
    url: '/api/demo/erp_qm_inspection/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmInspectionDetail(id) {
  return request({
    url: `/api/demo/erp_qm_inspection/${id}`,
    method: 'get'
  })
}
export function createErpQmInspection(data) {
  return request({
    url: '/api/demo/erp_qm_inspection',
    method: 'post',
    data
  })
}
export function updateErpQmInspection(id, data) {
  return request({
    url: '/api/demo/erp_qm_inspection',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmInspection(id) {
  return request({
    url: `/api/demo/erp_qm_inspection/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
