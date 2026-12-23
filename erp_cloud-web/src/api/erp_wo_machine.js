import request, { toPageData } from '@/utils/request'

// 设备工时接口：erp_wo_machine（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoMachineList(params) {
  return request({
    url: '/api/demo/erp_wo_machine/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoMachine(params) {
  return request({
    url: '/api/demo/erp_wo_machine/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoMachineDetail(id) {
  return request({
    url: `/api/demo/erp_wo_machine/${id}`,
    method: 'get'
  })
}
export function createErpWoMachine(data) {
  return request({
    url: '/api/demo/erp_wo_machine',
    method: 'post',
    data
  })
}
export function updateErpWoMachine(id, data) {
  return request({
    url: '/api/demo/erp_wo_machine',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoMachine(id) {
  return request({
    url: `/api/demo/erp_wo_machine/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
