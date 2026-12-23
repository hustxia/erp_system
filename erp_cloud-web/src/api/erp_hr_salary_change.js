import request, { toPageData } from '@/utils/request'

// 调薪记录接口：erp_hr_salary_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrSalaryChangeList(params) {
  return request({
    url: '/api/demo/erp_hr_salary_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrSalaryChange(params) {
  return request({
    url: '/api/demo/erp_hr_salary_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrSalaryChangeDetail(id) {
  return request({
    url: `/api/demo/erp_hr_salary_change/${id}`,
    method: 'get'
  })
}
export function createErpHrSalaryChange(data) {
  return request({
    url: '/api/demo/erp_hr_salary_change',
    method: 'post',
    data
  })
}
export function updateErpHrSalaryChange(id, data) {
  return request({
    url: '/api/demo/erp_hr_salary_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrSalaryChange(id) {
  return request({
    url: `/api/demo/erp_hr_salary_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
