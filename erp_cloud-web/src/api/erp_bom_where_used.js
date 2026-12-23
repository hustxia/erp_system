import request, { toPageData } from '@/utils/request'

// 反查用量接口：erp_bom_where_used（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomWhereUsedList(params) {
  return request({
    url: '/api/demo/erp_bom_where_used/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomWhereUsed(params) {
  return request({
    url: '/api/demo/erp_bom_where_used/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomWhereUsedDetail(id) {
  return request({
    url: `/api/demo/erp_bom_where_used/${id}`,
    method: 'get'
  })
}
export function createErpBomWhereUsed(data) {
  return request({
    url: '/api/demo/erp_bom_where_used',
    method: 'post',
    data
  })
}
export function updateErpBomWhereUsed(id, data) {
  return request({
    url: '/api/demo/erp_bom_where_used',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomWhereUsed(id) {
  return request({
    url: `/api/demo/erp_bom_where_used/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
