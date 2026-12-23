import request, { toPageData } from '@/utils/request'

// 职级档案接口：erp_hr_grade（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrGradeList(params) {
  return request({
    url: '/api/demo/erp_hr_grade/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrGrade(params) {
  return request({
    url: '/api/demo/erp_hr_grade/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrGradeDetail(id) {
  return request({
    url: `/api/demo/erp_hr_grade/${id}`,
    method: 'get'
  })
}
export function createErpHrGrade(data) {
  return request({
    url: '/api/demo/erp_hr_grade',
    method: 'post',
    data
  })
}
export function updateErpHrGrade(id, data) {
  return request({
    url: '/api/demo/erp_hr_grade',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrGrade(id) {
  return request({
    url: `/api/demo/erp_hr_grade/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
