import request, { toPageData } from '@/utils/request'

// 信用冻结接口：erp_so_credit_hold（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoCreditHoldList(params) {
  return request({
    url: '/api/demo/erp_so_credit_hold/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoCreditHold(params) {
  return request({
    url: '/api/demo/erp_so_credit_hold/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoCreditHoldDetail(id) {
  return request({
    url: `/api/demo/erp_so_credit_hold/${id}`,
    method: 'get'
  })
}
export function createErpSoCreditHold(data) {
  return request({
    url: '/api/demo/erp_so_credit_hold',
    method: 'post',
    data
  })
}
export function updateErpSoCreditHold(id, data) {
  return request({
    url: '/api/demo/erp_so_credit_hold',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoCreditHold(id) {
  return request({
    url: `/api/demo/erp_so_credit_hold/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
