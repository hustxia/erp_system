import request, { toPageData } from '@/utils/request'

// 标签关联接口：erp_crm_tag_ref（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmTagRefList(params) {
  return request({
    url: '/api/demo/erp_crm_tag_ref/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmTagRef(params) {
  return request({
    url: '/api/demo/erp_crm_tag_ref/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmTagRefDetail(id) {
  return request({
    url: `/api/demo/erp_crm_tag_ref/${id}`,
    method: 'get'
  })
}
export function createErpCrmTagRef(data) {
  return request({
    url: '/api/demo/erp_crm_tag_ref',
    method: 'post',
    data
  })
}
export function updateErpCrmTagRef(id, data) {
  return request({
    url: '/api/demo/erp_crm_tag_ref',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmTagRef(id) {
  return request({
    url: `/api/demo/erp_crm_tag_ref/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
