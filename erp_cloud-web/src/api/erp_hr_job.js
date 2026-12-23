import request, { toPageData } from '@/utils/request'

// 岗位档案接口：erp_hr_job（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrJobList(params) {
  return request({
    url: '/api/demo/erp_hr_job/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrJob(params) {
  return request({
    url: '/api/demo/erp_hr_job/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrJobDetail(id) {
  return request({
    url: `/api/demo/erp_hr_job/${id}`,
    method: 'get'
  })
}
export function createErpHrJob(data) {
  return request({
    url: '/api/demo/erp_hr_job',
    method: 'post',
    data
  })
}
export function updateErpHrJob(id, data) {
  return request({
    url: '/api/demo/erp_hr_job',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrJob(id) {
  return request({
    url: `/api/demo/erp_hr_job/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
