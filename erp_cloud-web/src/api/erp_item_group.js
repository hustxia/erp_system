import request, { toPageData } from '@/utils/request'

// 物料组接口：erp_item_group（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemGroupList(params) {
  return request({
    url: '/api/demo/erp_item_group/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemGroup(params) {
  return request({
    url: '/api/demo/erp_item_group/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemGroupDetail(id) {
  return request({
    url: `/api/demo/erp_item_group/${id}`,
    method: 'get'
  })
}
export function createErpItemGroup(data) {
  return request({
    url: '/api/demo/erp_item_group',
    method: 'post',
    data
  })
}
export function updateErpItemGroup(id, data) {
  return request({
    url: '/api/demo/erp_item_group',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemGroup(id) {
  return request({
    url: `/api/demo/erp_item_group/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
