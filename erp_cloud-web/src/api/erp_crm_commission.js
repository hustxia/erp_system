import request, { toPageData } from '@/utils/request'

// 佣金接口：erp_crm_commission（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmCommissionList(params) {
  return request({
    url: '/api/demo/erp_crm_commission/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmCommission(params) {
  return request({
    url: '/api/demo/erp_crm_commission/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmCommissionDetail(id) {
  return request({
    url: `/api/demo/erp_crm_commission/${id}`,
    method: 'get'
  })
}
export function createErpCrmCommission(data) {
  return request({
    url: '/api/demo/erp_crm_commission',
    method: 'post',
    data
  })
}
export function updateErpCrmCommission(id, data) {
  return request({
    url: '/api/demo/erp_crm_commission',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmCommission(id) {
  return request({
    url: `/api/demo/erp_crm_commission/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
