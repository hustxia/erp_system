import request, { toPageData } from '@/utils/request'

// 备件库存接口：erp_em_spare_stock（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmSpareStockList(params) {
  return request({
    url: '/api/demo/erp_em_spare_stock/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmSpareStock(params) {
  return request({
    url: '/api/demo/erp_em_spare_stock/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmSpareStockDetail(id) {
  return request({
    url: `/api/demo/erp_em_spare_stock/${id}`,
    method: 'get'
  })
}
export function createErpEmSpareStock(data) {
  return request({
    url: '/api/demo/erp_em_spare_stock',
    method: 'post',
    data
  })
}
export function updateErpEmSpareStock(id, data) {
  return request({
    url: '/api/demo/erp_em_spare_stock',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmSpareStock(id) {
  return request({
    url: `/api/demo/erp_em_spare_stock/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
