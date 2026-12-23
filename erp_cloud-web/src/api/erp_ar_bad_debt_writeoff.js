import request, { toPageData } from '@/utils/request'

// 坏账核销接口：erp_ar_bad_debt_writeoff（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArBadDebtWriteoffList(params) {
  return request({
    url: '/api/demo/erp_ar_bad_debt_writeoff/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArBadDebtWriteoff(params) {
  return request({
    url: '/api/demo/erp_ar_bad_debt_writeoff/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArBadDebtWriteoffDetail(id) {
  return request({
    url: `/api/demo/erp_ar_bad_debt_writeoff/${id}`,
    method: 'get'
  })
}
export function createErpArBadDebtWriteoff(data) {
  return request({
    url: '/api/demo/erp_ar_bad_debt_writeoff',
    method: 'post',
    data
  })
}
export function updateErpArBadDebtWriteoff(id, data) {
  return request({
    url: '/api/demo/erp_ar_bad_debt_writeoff',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArBadDebtWriteoff(id) {
  return request({
    url: `/api/demo/erp_ar_bad_debt_writeoff/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
