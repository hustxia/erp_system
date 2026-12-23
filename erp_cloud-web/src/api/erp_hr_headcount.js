import request, { toPageData } from '@/utils/request'

// 编制管理接口：erp_hr_headcount（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrHeadcountList(params) {
  return request({
    url: '/api/demo/erp_hr_headcount/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrHeadcount(params) {
  return request({
    url: '/api/demo/erp_hr_headcount/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrHeadcountDetail(id) {
  return request({
    url: `/api/demo/erp_hr_headcount/${id}`,
    method: 'get'
  })
}
export function createErpHrHeadcount(data) {
  return request({
    url: '/api/demo/erp_hr_headcount',
    method: 'post',
    data
  })
}
export function updateErpHrHeadcount(id, data) {
  return request({
    url: '/api/demo/erp_hr_headcount',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrHeadcount(id) {
  return request({
    url: `/api/demo/erp_hr_headcount/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
