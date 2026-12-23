import request, { toPageData } from '@/utils/request'

// 定时任务接口：erp_sys_job（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysJobList(params) {
  return request({
    url: '/api/demo/erp_sys_job/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysJobOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_job/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysJob(params) {
  return request({
    url: '/api/demo/erp_sys_job/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysJobDetail(id) {
  return request({
    url: `/api/demo/erp_sys_job/${id}`,
    method: 'get'
  })
}
export function createErpSysJob(data) {
  return request({
    url: '/api/demo/erp_sys_job',
    method: 'post',
    data
  })
}
export function updateErpSysJob(id, data) {
  return request({
    url: '/api/demo/erp_sys_job',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysJob(id) {
  return request({
    url: `/api/demo/erp_sys_job/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
