import request, { toPageData } from '@/utils/request'

// BOM变更接口：erp_bom_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomChangeList(params) {
  return request({
    url: '/api/demo/erp_bom_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomChange(params) {
  return request({
    url: '/api/demo/erp_bom_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomChangeDetail(id) {
  return request({
    url: `/api/demo/erp_bom_change/${id}`,
    method: 'get'
  })
}
export function createErpBomChange(data) {
  return request({
    url: '/api/demo/erp_bom_change',
    method: 'post',
    data
  })
}
export function updateErpBomChange(id, data) {
  return request({
    url: '/api/demo/erp_bom_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomChange(id) {
  return request({
    url: `/api/demo/erp_bom_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
