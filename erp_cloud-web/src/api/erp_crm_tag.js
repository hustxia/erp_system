import request, { toPageData } from '@/utils/request'

// 客户标签接口：erp_crm_tag（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmTagList(params) {
  return request({
    url: '/api/demo/erp_crm_tag/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmTag(params) {
  return request({
    url: '/api/demo/erp_crm_tag/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmTagDetail(id) {
  return request({
    url: `/api/demo/erp_crm_tag/${id}`,
    method: 'get'
  })
}
export function createErpCrmTag(data) {
  return request({
    url: '/api/demo/erp_crm_tag',
    method: 'post',
    data
  })
}
export function updateErpCrmTag(id, data) {
  return request({
    url: '/api/demo/erp_crm_tag',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmTag(id) {
  return request({
    url: `/api/demo/erp_crm_tag/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
