import request, { toPageData } from '@/utils/request'

// BOM展开接口：erp_bom_explosion（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomExplosionList(params) {
  return request({
    url: '/api/demo/erp_bom_explosion/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomExplosion(params) {
  return request({
    url: '/api/demo/erp_bom_explosion/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomExplosionDetail(id) {
  return request({
    url: `/api/demo/erp_bom_explosion/${id}`,
    method: 'get'
  })
}
export function createErpBomExplosion(data) {
  return request({
    url: '/api/demo/erp_bom_explosion',
    method: 'post',
    data
  })
}
export function updateErpBomExplosion(id, data) {
  return request({
    url: '/api/demo/erp_bom_explosion',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomExplosion(id) {
  return request({
    url: `/api/demo/erp_bom_explosion/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
