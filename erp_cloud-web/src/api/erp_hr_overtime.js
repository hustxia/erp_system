import request, { toPageData } from '@/utils/request'

// 加班单接口：erp_hr_overtime（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrOvertimeList(params) {
  return request({
    url: '/api/demo/erp_hr_overtime/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrOvertime(params) {
  return request({
    url: '/api/demo/erp_hr_overtime/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrOvertimeDetail(id) {
  return request({
    url: `/api/demo/erp_hr_overtime/${id}`,
    method: 'get'
  })
}
export function createErpHrOvertime(data) {
  return request({
    url: '/api/demo/erp_hr_overtime',
    method: 'post',
    data
  })
}
export function updateErpHrOvertime(id, data) {
  return request({
    url: '/api/demo/erp_hr_overtime',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrOvertime(id) {
  return request({
    url: `/api/demo/erp_hr_overtime/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
