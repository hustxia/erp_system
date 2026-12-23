import request, { toPageData } from '@/utils/request'

// 满意度调查接口：erp_crm_survey（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmSurveyList(params) {
  return request({
    url: '/api/demo/erp_crm_survey/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmSurvey(params) {
  return request({
    url: '/api/demo/erp_crm_survey/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmSurveyDetail(id) {
  return request({
    url: `/api/demo/erp_crm_survey/${id}`,
    method: 'get'
  })
}
export function createErpCrmSurvey(data) {
  return request({
    url: '/api/demo/erp_crm_survey',
    method: 'post',
    data
  })
}
export function updateErpCrmSurvey(id, data) {
  return request({
    url: '/api/demo/erp_crm_survey',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmSurvey(id) {
  return request({
    url: `/api/demo/erp_crm_survey/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
