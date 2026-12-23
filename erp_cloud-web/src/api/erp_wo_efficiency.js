import request, { toPageData } from '@/utils/request'

// 效率分析接口：erp_wo_efficiency（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoEfficiencyList(params) {
  return request({
    url: '/api/demo/erp_wo_efficiency/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoEfficiency(params) {
  return request({
    url: '/api/demo/erp_wo_efficiency/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoEfficiencyDetail(id) {
  return request({
    url: `/api/demo/erp_wo_efficiency/${id}`,
    method: 'get'
  })
}
export function createErpWoEfficiency(data) {
  return request({
    url: '/api/demo/erp_wo_efficiency',
    method: 'post',
    data
  })
}
export function updateErpWoEfficiency(id, data) {
  return request({
    url: '/api/demo/erp_wo_efficiency',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoEfficiency(id) {
  return request({
    url: `/api/demo/erp_wo_efficiency/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
