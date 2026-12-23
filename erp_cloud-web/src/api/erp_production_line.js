import request, { toPageData } from '@/utils/request'

// 产线档案接口：erp_production_line（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductionLineList(params) {
  return request({
    url: '/api/demo/erp_production_line/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProductionLine(params) {
  return request({
    url: '/api/demo/erp_production_line/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductionLineDetail(id) {
  return request({
    url: `/api/demo/erp_production_line/${id}`,
    method: 'get'
  })
}
export function createErpProductionLine(data) {
  return request({
    url: '/api/demo/erp_production_line',
    method: 'post',
    data
  })
}
export function updateErpProductionLine(id, data) {
  return request({
    url: '/api/demo/erp_production_line',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProductionLine(id) {
  return request({
    url: `/api/demo/erp_production_line/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
