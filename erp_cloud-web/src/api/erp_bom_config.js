import request, { toPageData } from '@/utils/request'

// 配置BOM接口：erp_bom_config（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomConfigList(params) {
  return request({
    url: '/api/demo/erp_bom_config/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomConfig(params) {
  return request({
    url: '/api/demo/erp_bom_config/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomConfigDetail(id) {
  return request({
    url: `/api/demo/erp_bom_config/${id}`,
    method: 'get'
  })
}
export function createErpBomConfig(data) {
  return request({
    url: '/api/demo/erp_bom_config',
    method: 'post',
    data
  })
}
export function updateErpBomConfig(id, data) {
  return request({
    url: '/api/demo/erp_bom_config',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomConfig(id) {
  return request({
    url: `/api/demo/erp_bom_config/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
