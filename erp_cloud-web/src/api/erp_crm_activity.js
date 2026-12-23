import request, { toPageData } from '@/utils/request'

// 跟进活动接口：erp_crm_activity（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmActivityList(params) {
  return request({
    url: '/api/demo/erp_crm_activity/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmActivity(params) {
  return request({
    url: '/api/demo/erp_crm_activity/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmActivityDetail(id) {
  return request({
    url: `/api/demo/erp_crm_activity/${id}`,
    method: 'get'
  })
}
export function createErpCrmActivity(data) {
  return request({
    url: '/api/demo/erp_crm_activity',
    method: 'post',
    data
  })
}
export function updateErpCrmActivity(id, data) {
  return request({
    url: '/api/demo/erp_crm_activity',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmActivity(id) {
  return request({
    url: `/api/demo/erp_crm_activity/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
