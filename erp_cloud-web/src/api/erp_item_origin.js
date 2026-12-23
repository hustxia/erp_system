import request, { toPageData } from '@/utils/request'

// 物料来源接口：erp_item_origin（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemOriginList(params) {
  return request({
    url: '/api/demo/erp_item_origin/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemOrigin(params) {
  return request({
    url: '/api/demo/erp_item_origin/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemOriginDetail(id) {
  return request({
    url: `/api/demo/erp_item_origin/${id}`,
    method: 'get'
  })
}
export function createErpItemOrigin(data) {
  return request({
    url: '/api/demo/erp_item_origin',
    method: 'post',
    data
  })
}
export function updateErpItemOrigin(id, data) {
  return request({
    url: '/api/demo/erp_item_origin',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemOrigin(id) {
  return request({
    url: `/api/demo/erp_item_origin/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
