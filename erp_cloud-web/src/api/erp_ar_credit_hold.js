import request, { toPageData } from '@/utils/request'

// 信用冻结接口：erp_ar_credit_hold（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArCreditHoldList(params) {
  return request({
    url: '/api/demo/erp_ar_credit_hold/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArCreditHold(params) {
  return request({
    url: '/api/demo/erp_ar_credit_hold/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArCreditHoldDetail(id) {
  return request({
    url: `/api/demo/erp_ar_credit_hold/${id}`,
    method: 'get'
  })
}
export function createErpArCreditHold(data) {
  return request({
    url: '/api/demo/erp_ar_credit_hold',
    method: 'post',
    data
  })
}
export function updateErpArCreditHold(id, data) {
  return request({
    url: '/api/demo/erp_ar_credit_hold',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArCreditHold(id) {
  return request({
    url: `/api/demo/erp_ar_credit_hold/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
