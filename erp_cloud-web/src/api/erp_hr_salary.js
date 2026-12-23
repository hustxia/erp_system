import request, { toPageData } from '@/utils/request'

// 薪资标准接口：erp_hr_salary（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrSalaryList(params) {
  return request({
    url: '/api/demo/erp_hr_salary/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrSalary(params) {
  return request({
    url: '/api/demo/erp_hr_salary/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrSalaryDetail(id) {
  return request({
    url: `/api/demo/erp_hr_salary/${id}`,
    method: 'get'
  })
}
export function createErpHrSalary(data) {
  return request({
    url: '/api/demo/erp_hr_salary',
    method: 'post',
    data
  })
}
export function updateErpHrSalary(id, data) {
  return request({
    url: '/api/demo/erp_hr_salary',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrSalary(id) {
  return request({
    url: `/api/demo/erp_hr_salary/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
