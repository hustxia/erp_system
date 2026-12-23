import request, { toPageData } from '@/utils/request'

// 信用检查接口：erp_so_credit_check（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoCreditCheckList(params) {
  return request({
    url: '/api/demo/erp_so_credit_check/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoCreditCheck(params) {
  return request({
    url: '/api/demo/erp_so_credit_check/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoCreditCheckDetail(id) {
  return request({
    url: `/api/demo/erp_so_credit_check/${id}`,
    method: 'get'
  })
}
export function createErpSoCreditCheck(data) {
  return request({
    url: '/api/demo/erp_so_credit_check',
    method: 'post',
    data
  })
}
export function updateErpSoCreditCheck(id, data) {
  return request({
    url: '/api/demo/erp_so_credit_check',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoCreditCheck(id) {
  return request({
    url: `/api/demo/erp_so_credit_check/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
