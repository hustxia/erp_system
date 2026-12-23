import request, { toPageData } from '@/utils/request'

// 工资明细接口：erp_hr_payroll_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrPayrollItemList(params) {
  return request({
    url: '/api/demo/erp_hr_payroll_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrPayrollItem(params) {
  return request({
    url: '/api/demo/erp_hr_payroll_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrPayrollItemDetail(id) {
  return request({
    url: `/api/demo/erp_hr_payroll_item/${id}`,
    method: 'get'
  })
}
export function createErpHrPayrollItem(data) {
  return request({
    url: '/api/demo/erp_hr_payroll_item',
    method: 'post',
    data
  })
}
export function updateErpHrPayrollItem(id, data) {
  return request({
    url: '/api/demo/erp_hr_payroll_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrPayrollItem(id) {
  return request({
    url: `/api/demo/erp_hr_payroll_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
