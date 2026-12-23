import request, { toPageData } from '@/utils/request'

// 问卷题目接口：erp_oa_survey_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaSurveyItemList(params) {
  return request({
    url: '/api/demo/erp_oa_survey_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaSurveyItem(params) {
  return request({
    url: '/api/demo/erp_oa_survey_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaSurveyItemDetail(id) {
  return request({
    url: `/api/demo/erp_oa_survey_item/${id}`,
    method: 'get'
  })
}
export function createErpOaSurveyItem(data) {
  return request({
    url: '/api/demo/erp_oa_survey_item',
    method: 'post',
    data
  })
}
export function updateErpOaSurveyItem(id, data) {
  return request({
    url: '/api/demo/erp_oa_survey_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaSurveyItem(id) {
  return request({
    url: `/api/demo/erp_oa_survey_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
