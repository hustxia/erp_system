import request, { toPageData } from '@/utils/request'

// 流失预警接口：erp_crm_churn（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmChurnList(params) {
  return request({
    url: '/api/demo/erp_crm_churn/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmChurn(params) {
  return request({
    url: '/api/demo/erp_crm_churn/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmChurnDetail(id) {
  return request({
    url: `/api/demo/erp_crm_churn/${id}`,
    method: 'get'
  })
}
export function createErpCrmChurn(data) {
  return request({
    url: '/api/demo/erp_crm_churn',
    method: 'post',
    data
  })
}
export function updateErpCrmChurn(id, data) {
  return request({
    url: '/api/demo/erp_crm_churn',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmChurn(id) {
  return request({
    url: `/api/demo/erp_crm_churn/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
