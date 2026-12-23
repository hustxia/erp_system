import request, { toPageData } from '@/utils/request'

// 任务日志接口：erp_sys_job_log（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysJobLogList(params) {
  return request({
    url: '/api/demo/erp_sys_job_log/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysJobLogOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_job_log/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysJobLog(params) {
  return request({
    url: '/api/demo/erp_sys_job_log/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysJobLogDetail(id) {
  return request({
    url: `/api/demo/erp_sys_job_log/${id}`,
    method: 'get'
  })
}
export function createErpSysJobLog(data) {
  return request({
    url: '/api/demo/erp_sys_job_log',
    method: 'post',
    data
  })
}
export function updateErpSysJobLog(id, data) {
  return request({
    url: '/api/demo/erp_sys_job_log',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysJobLog(id) {
  return request({
    url: `/api/demo/erp_sys_job_log/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
