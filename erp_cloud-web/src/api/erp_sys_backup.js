import request, { toPageData } from '@/utils/request'

// 备份记录接口：erp_sys_backup（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysBackupList(params) {
  return request({
    url: '/api/demo/erp_sys_backup/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysBackupOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_backup/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysBackup(params) {
  return request({
    url: '/api/demo/erp_sys_backup/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysBackupDetail(id) {
  return request({
    url: `/api/demo/erp_sys_backup/${id}`,
    method: 'get'
  })
}
export function createErpSysBackup(data) {
  return request({
    url: '/api/demo/erp_sys_backup',
    method: 'post',
    data
  })
}
export function updateErpSysBackup(id, data) {
  return request({
    url: '/api/demo/erp_sys_backup',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysBackup(id) {
  return request({
    url: `/api/demo/erp_sys_backup/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
