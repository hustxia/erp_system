import request, { toPageData } from '@/utils/request'

// 升级记录接口：erp_sys_upgrade（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSysUpgradeList(params) {
  return request({
    url: '/api/demo/erp_sys_upgrade/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpSysUpgradeOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_sys_upgrade/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpSysUpgrade(params) {
  return request({
    url: '/api/demo/erp_sys_upgrade/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSysUpgradeDetail(id) {
  return request({
    url: `/api/demo/erp_sys_upgrade/${id}`,
    method: 'get'
  })
}
export function createErpSysUpgrade(data) {
  return request({
    url: '/api/demo/erp_sys_upgrade',
    method: 'post',
    data
  })
}
export function updateErpSysUpgrade(id, data) {
  return request({
    url: '/api/demo/erp_sys_upgrade',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSysUpgrade(id) {
  return request({
    url: `/api/demo/erp_sys_upgrade/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
