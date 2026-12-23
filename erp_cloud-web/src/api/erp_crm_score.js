import request, { toPageData } from '@/utils/request'

// 客户评分接口：erp_crm_score（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmScoreList(params) {
  return request({
    url: '/api/demo/erp_crm_score/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmScore(params) {
  return request({
    url: '/api/demo/erp_crm_score/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmScoreDetail(id) {
  return request({
    url: `/api/demo/erp_crm_score/${id}`,
    method: 'get'
  })
}
export function createErpCrmScore(data) {
  return request({
    url: '/api/demo/erp_crm_score',
    method: 'post',
    data
  })
}
export function updateErpCrmScore(id, data) {
  return request({
    url: '/api/demo/erp_crm_score',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmScore(id) {
  return request({
    url: `/api/demo/erp_crm_score/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
