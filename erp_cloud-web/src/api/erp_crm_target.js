import request, { toPageData } from '@/utils/request'

// 营销目标接口：erp_crm_target（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmTargetList(params) {
  return request({
    url: '/api/demo/erp_crm_target/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmTarget(params) {
  return request({
    url: '/api/demo/erp_crm_target/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmTargetDetail(id) {
  return request({
    url: `/api/demo/erp_crm_target/${id}`,
    method: 'get'
  })
}
export function createErpCrmTarget(data) {
  return request({
    url: '/api/demo/erp_crm_target',
    method: 'post',
    data
  })
}
export function updateErpCrmTarget(id, data) {
  return request({
    url: '/api/demo/erp_crm_target',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmTarget(id) {
  return request({
    url: `/api/demo/erp_crm_target/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
