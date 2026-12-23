import request, { toPageData } from '@/utils/request'

// 工位档案接口：erp_workstation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWorkstationList(params) {
  return request({
    url: '/api/demo/erp_workstation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWorkstation(params) {
  return request({
    url: '/api/demo/erp_workstation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWorkstationDetail(id) {
  return request({
    url: `/api/demo/erp_workstation/${id}`,
    method: 'get'
  })
}
export function createErpWorkstation(data) {
  return request({
    url: '/api/demo/erp_workstation',
    method: 'post',
    data
  })
}
export function updateErpWorkstation(id, data) {
  return request({
    url: '/api/demo/erp_workstation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWorkstation(id) {
  return request({
    url: `/api/demo/erp_workstation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
