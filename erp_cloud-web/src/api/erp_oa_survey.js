import request, { toPageData } from '@/utils/request'

// 问卷调查接口：erp_oa_survey（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaSurveyList(params) {
  return request({
    url: '/api/demo/erp_oa_survey/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaSurvey(params) {
  return request({
    url: '/api/demo/erp_oa_survey/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaSurveyDetail(id) {
  return request({
    url: `/api/demo/erp_oa_survey/${id}`,
    method: 'get'
  })
}
export function createErpOaSurvey(data) {
  return request({
    url: '/api/demo/erp_oa_survey',
    method: 'post',
    data
  })
}
export function updateErpOaSurvey(id, data) {
  return request({
    url: '/api/demo/erp_oa_survey',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaSurvey(id) {
  return request({
    url: `/api/demo/erp_oa_survey/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
