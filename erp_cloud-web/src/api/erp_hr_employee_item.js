import request, { toPageData } from '@/utils/request'

// 员工明细接口：erp_hr_employee_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrEmployeeItemList(params) {
  return request({
    url: '/api/demo/erp_hr_employee_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrEmployeeItem(params) {
  return request({
    url: '/api/demo/erp_hr_employee_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrEmployeeItemDetail(id) {
  return request({
    url: `/api/demo/erp_hr_employee_item/${id}`,
    method: 'get'
  })
}
export function createErpHrEmployeeItem(data) {
  return request({
    url: '/api/demo/erp_hr_employee_item',
    method: 'post',
    data
  })
}
export function updateErpHrEmployeeItem(id, data) {
  return request({
    url: '/api/demo/erp_hr_employee_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrEmployeeItem(id) {
  return request({
    url: `/api/demo/erp_hr_employee_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
