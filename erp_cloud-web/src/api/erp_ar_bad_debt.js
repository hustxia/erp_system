import request, { toPageData } from '@/utils/request'

// 坏账计提接口：erp_ar_bad_debt（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArBadDebtList(params) {
  return request({
    url: '/api/demo/erp_ar_bad_debt/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArBadDebt(params) {
  return request({
    url: '/api/demo/erp_ar_bad_debt/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArBadDebtDetail(id) {
  return request({
    url: `/api/demo/erp_ar_bad_debt/${id}`,
    method: 'get'
  })
}
export function createErpArBadDebt(data) {
  return request({
    url: '/api/demo/erp_ar_bad_debt',
    method: 'post',
    data
  })
}
export function updateErpArBadDebt(id, data) {
  return request({
    url: '/api/demo/erp_ar_bad_debt',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArBadDebt(id) {
  return request({
    url: `/api/demo/erp_ar_bad_debt/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
