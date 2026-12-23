import request, { toPageData } from '@/utils/request'

// 工资单接口：erp_hr_payroll（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrPayrollList(params) {
  return request({
    url: '/api/demo/erp_hr_payroll/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrPayroll(params) {
  return request({
    url: '/api/demo/erp_hr_payroll/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrPayrollDetail(id) {
  return request({
    url: `/api/demo/erp_hr_payroll/${id}`,
    method: 'get'
  })
}
export function createErpHrPayroll(data) {
  return request({
    url: '/api/demo/erp_hr_payroll',
    method: 'post',
    data
  })
}
export function updateErpHrPayroll(id, data) {
  return request({
    url: '/api/demo/erp_hr_payroll',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrPayroll(id) {
  return request({
    url: `/api/demo/erp_hr_payroll/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
