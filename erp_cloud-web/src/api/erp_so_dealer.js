import request, { toPageData } from '@/utils/request'

// 经销商档案接口：erp_so_dealer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoDealerList(params) {
  return request({
    url: '/api/demo/erp_so_dealer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoDealer(params) {
  return request({
    url: '/api/demo/erp_so_dealer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoDealerDetail(id) {
  return request({
    url: `/api/demo/erp_so_dealer/${id}`,
    method: 'get'
  })
}
export function createErpSoDealer(data) {
  return request({
    url: '/api/demo/erp_so_dealer',
    method: 'post',
    data
  })
}
export function updateErpSoDealer(id, data) {
  return request({
    url: '/api/demo/erp_so_dealer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoDealer(id) {
  return request({
    url: `/api/demo/erp_so_dealer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
