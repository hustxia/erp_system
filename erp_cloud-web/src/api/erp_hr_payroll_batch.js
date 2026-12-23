import request, { toPageData } from '@/utils/request'

// 工资批次接口：erp_hr_payroll_batch（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrPayrollBatchList(params) {
  return request({
    url: '/api/demo/erp_hr_payroll_batch/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrPayrollBatch(params) {
  return request({
    url: '/api/demo/erp_hr_payroll_batch/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrPayrollBatchDetail(id) {
  return request({
    url: `/api/demo/erp_hr_payroll_batch/${id}`,
    method: 'get'
  })
}
export function createErpHrPayrollBatch(data) {
  return request({
    url: '/api/demo/erp_hr_payroll_batch',
    method: 'post',
    data
  })
}
export function updateErpHrPayrollBatch(id, data) {
  return request({
    url: '/api/demo/erp_hr_payroll_batch',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrPayrollBatch(id) {
  return request({
    url: `/api/demo/erp_hr_payroll_batch/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
