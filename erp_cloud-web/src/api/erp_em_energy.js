import request, { toPageData } from '@/utils/request'

// 能耗记录接口：erp_em_energy（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmEnergyList(params) {
  return request({
    url: '/api/demo/erp_em_energy/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmEnergy(params) {
  return request({
    url: '/api/demo/erp_em_energy/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmEnergyDetail(id) {
  return request({
    url: `/api/demo/erp_em_energy/${id}`,
    method: 'get'
  })
}
export function createErpEmEnergy(data) {
  return request({
    url: '/api/demo/erp_em_energy',
    method: 'post',
    data
  })
}
export function updateErpEmEnergy(id, data) {
  return request({
    url: '/api/demo/erp_em_energy',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmEnergy(id) {
  return request({
    url: `/api/demo/erp_em_energy/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
