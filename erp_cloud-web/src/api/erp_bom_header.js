import request, { toPageData } from '@/utils/request'

// BOM主档接口：erp_bom_header（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomHeaderList(params) {
  return request({
    url: '/api/demo/erp_bom_header/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomHeader(params) {
  return request({
    url: '/api/demo/erp_bom_header/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomHeaderDetail(id) {
  return request({
    url: `/api/demo/erp_bom_header/${id}`,
    method: 'get'
  })
}
export function createErpBomHeader(data) {
  return request({
    url: '/api/demo/erp_bom_header',
    method: 'post',
    data
  })
}
export function updateErpBomHeader(id, data) {
  return request({
    url: '/api/demo/erp_bom_header',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomHeader(id) {
  return request({
    url: `/api/demo/erp_bom_header/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
