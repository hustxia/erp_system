import request, { toPageData } from '@/utils/request'

// 邮件记录接口：erp_crm_email（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmEmailList(params) {
  return request({
    url: '/api/demo/erp_crm_email/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmEmail(params) {
  return request({
    url: '/api/demo/erp_crm_email/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmEmailDetail(id) {
  return request({
    url: `/api/demo/erp_crm_email/${id}`,
    method: 'get'
  })
}
export function createErpCrmEmail(data) {
  return request({
    url: '/api/demo/erp_crm_email',
    method: 'post',
    data
  })
}
export function updateErpCrmEmail(id, data) {
  return request({
    url: '/api/demo/erp_crm_email',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmEmail(id) {
  return request({
    url: `/api/demo/erp_crm_email/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
