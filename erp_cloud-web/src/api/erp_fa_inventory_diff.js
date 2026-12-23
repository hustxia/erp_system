import request, { toPageData } from '@/utils/request'

// 盘盈盘亏接口：erp_fa_inventory_diff（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaInventoryDiffList(params) {
  return request({
    url: '/api/demo/erp_fa_inventory_diff/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaInventoryDiff(params) {
  return request({
    url: '/api/demo/erp_fa_inventory_diff/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaInventoryDiffDetail(id) {
  return request({
    url: `/api/demo/erp_fa_inventory_diff/${id}`,
    method: 'get'
  })
}
export function createErpFaInventoryDiff(data) {
  return request({
    url: '/api/demo/erp_fa_inventory_diff',
    method: 'post',
    data
  })
}
export function updateErpFaInventoryDiff(id, data) {
  return request({
    url: '/api/demo/erp_fa_inventory_diff',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaInventoryDiff(id) {
  return request({
    url: `/api/demo/erp_fa_inventory_diff/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
