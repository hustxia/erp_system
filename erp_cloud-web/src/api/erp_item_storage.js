import request, { toPageData } from '@/utils/request'

// 物料存储属性接口：erp_item_storage（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemStorageList(params) {
  return request({
    url: '/api/demo/erp_item_storage/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemStorage(params) {
  return request({
    url: '/api/demo/erp_item_storage/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemStorageDetail(id) {
  return request({
    url: `/api/demo/erp_item_storage/${id}`,
    method: 'get'
  })
}
export function createErpItemStorage(data) {
  return request({
    url: '/api/demo/erp_item_storage',
    method: 'post',
    data
  })
}
export function updateErpItemStorage(id, data) {
  return request({
    url: '/api/demo/erp_item_storage',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemStorage(id) {
  return request({
    url: `/api/demo/erp_item_storage/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
