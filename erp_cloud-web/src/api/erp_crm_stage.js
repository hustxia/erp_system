import request, { toPageData } from '@/utils/request'

// 销售阶段接口：erp_crm_stage（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmStageList(params) {
  return request({
    url: '/api/demo/erp_crm_stage/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmStage(params) {
  return request({
    url: '/api/demo/erp_crm_stage/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmStageDetail(id) {
  return request({
    url: `/api/demo/erp_crm_stage/${id}`,
    method: 'get'
  })
}
export function createErpCrmStage(data) {
  return request({
    url: '/api/demo/erp_crm_stage',
    method: 'post',
    data
  })
}
export function updateErpCrmStage(id, data) {
  return request({
    url: '/api/demo/erp_crm_stage',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmStage(id) {
  return request({
    url: `/api/demo/erp_crm_stage/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
