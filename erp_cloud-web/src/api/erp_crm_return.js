import request, { toPageData } from '@/utils/request'

// 退货申请接口：erp_crm_return（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmReturnList(params) {
  return request({
    url: '/api/demo/erp_crm_return/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmReturn(params) {
  return request({
    url: '/api/demo/erp_crm_return/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmReturnDetail(id) {
  return request({
    url: `/api/demo/erp_crm_return/${id}`,
    method: 'get'
  })
}
export function createErpCrmReturn(data) {
  return request({
    url: '/api/demo/erp_crm_return',
    method: 'post',
    data
  })
}
export function updateErpCrmReturn(id, data) {
  return request({
    url: '/api/demo/erp_crm_return',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmReturn(id) {
  return request({
    url: `/api/demo/erp_crm_return/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
