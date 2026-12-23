import request, { toPageData } from '@/utils/request'

// 仓库档案接口：erp_warehouse（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWarehouseList(params) {
  return request({
    url: '/api/demo/erp_warehouse/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWarehouse(params) {
  return request({
    url: '/api/demo/erp_warehouse/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWarehouseDetail(id) {
  return request({
    url: `/api/demo/erp_warehouse/${id}`,
    method: 'get'
  })
}
export function createErpWarehouse(data) {
  return request({
    url: '/api/demo/erp_warehouse',
    method: 'post',
    data
  })
}
export function updateErpWarehouse(id, data) {
  return request({
    url: '/api/demo/erp_warehouse',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWarehouse(id) {
  return request({
    url: `/api/demo/erp_warehouse/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
