import request, { toPageData } from '@/utils/request'

// BOM展开接口：erp_mrp_bom_explode（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpBomExplodeList(params) {
  return request({
    url: '/api/demo/erp_mrp_bom_explode/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpBomExplode(params) {
  return request({
    url: '/api/demo/erp_mrp_bom_explode/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpBomExplodeDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_bom_explode/${id}`,
    method: 'get'
  })
}
export function createErpMrpBomExplode(data) {
  return request({
    url: '/api/demo/erp_mrp_bom_explode',
    method: 'post',
    data
  })
}
export function updateErpMrpBomExplode(id, data) {
  return request({
    url: '/api/demo/erp_mrp_bom_explode',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpBomExplode(id) {
  return request({
    url: `/api/demo/erp_mrp_bom_explode/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
