import request, { toPageData } from '@/utils/request'

// 销售结算接口：erp_so_settle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoSettleList(params) {
  return request({
    url: '/api/demo/erp_so_settle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoSettle(params) {
  return request({
    url: '/api/demo/erp_so_settle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoSettleDetail(id) {
  return request({
    url: `/api/demo/erp_so_settle/${id}`,
    method: 'get'
  })
}
export function createErpSoSettle(data) {
  return request({
    url: '/api/demo/erp_so_settle',
    method: 'post',
    data
  })
}
export function updateErpSoSettle(id, data) {
  return request({
    url: '/api/demo/erp_so_settle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoSettle(id) {
  return request({
    url: `/api/demo/erp_so_settle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
