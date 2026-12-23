import request, { toPageData } from '@/utils/request'

// 电话记录接口：erp_crm_call（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmCallList(params) {
  return request({
    url: '/api/demo/erp_crm_call/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmCall(params) {
  return request({
    url: '/api/demo/erp_crm_call/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmCallDetail(id) {
  return request({
    url: `/api/demo/erp_crm_call/${id}`,
    method: 'get'
  })
}
export function createErpCrmCall(data) {
  return request({
    url: '/api/demo/erp_crm_call',
    method: 'post',
    data
  })
}
export function updateErpCrmCall(id, data) {
  return request({
    url: '/api/demo/erp_crm_call',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmCall(id) {
  return request({
    url: `/api/demo/erp_crm_call/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
