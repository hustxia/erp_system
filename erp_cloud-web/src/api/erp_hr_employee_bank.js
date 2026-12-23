import request, { toPageData } from '@/utils/request'

// 员工银行账户接口：erp_hr_employee_bank（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrEmployeeBankList(params) {
  return request({
    url: '/api/demo/erp_hr_employee_bank/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrEmployeeBank(params) {
  return request({
    url: '/api/demo/erp_hr_employee_bank/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrEmployeeBankDetail(id) {
  return request({
    url: `/api/demo/erp_hr_employee_bank/${id}`,
    method: 'get'
  })
}
export function createErpHrEmployeeBank(data) {
  return request({
    url: '/api/demo/erp_hr_employee_bank',
    method: 'post',
    data
  })
}
export function updateErpHrEmployeeBank(id, data) {
  return request({
    url: '/api/demo/erp_hr_employee_bank',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrEmployeeBank(id) {
  return request({
    url: `/api/demo/erp_hr_employee_bank/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
