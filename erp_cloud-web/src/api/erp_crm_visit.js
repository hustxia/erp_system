import request, { toPageData } from '@/utils/request'

// 拜访记录接口：erp_crm_visit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmVisitList(params) {
  return request({
    url: '/api/demo/erp_crm_visit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmVisit(params) {
  return request({
    url: '/api/demo/erp_crm_visit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmVisitDetail(id) {
  return request({
    url: `/api/demo/erp_crm_visit/${id}`,
    method: 'get'
  })
}
export function createErpCrmVisit(data) {
  return request({
    url: '/api/demo/erp_crm_visit',
    method: 'post',
    data
  })
}
export function updateErpCrmVisit(id, data) {
  return request({
    url: '/api/demo/erp_crm_visit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmVisit(id) {
  return request({
    url: `/api/demo/erp_crm_visit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
