import request, { toPageData } from '@/utils/request'

// 供应清单接口：erp_mrp_supply（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpSupplyList(params) {
  return request({
    url: '/api/demo/erp_mrp_supply/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpSupply(params) {
  return request({
    url: '/api/demo/erp_mrp_supply/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpSupplyDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_supply/${id}`,
    method: 'get'
  })
}
export function createErpMrpSupply(data) {
  return request({
    url: '/api/demo/erp_mrp_supply',
    method: 'post',
    data
  })
}
export function updateErpMrpSupply(id, data) {
  return request({
    url: '/api/demo/erp_mrp_supply',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpSupply(id) {
  return request({
    url: `/api/demo/erp_mrp_supply/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
