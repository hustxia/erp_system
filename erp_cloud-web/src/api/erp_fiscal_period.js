import request, { toPageData } from '@/utils/request'

// 会计期间接口：erp_fiscal_period（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFiscalPeriodList(params) {
  return request({
    url: '/api/demo/erp_fiscal_period/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFiscalPeriod(params) {
  return request({
    url: '/api/demo/erp_fiscal_period/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFiscalPeriodDetail(id) {
  return request({
    url: `/api/demo/erp_fiscal_period/${id}`,
    method: 'get'
  })
}
export function createErpFiscalPeriod(data) {
  return request({
    url: '/api/demo/erp_fiscal_period',
    method: 'post',
    data
  })
}
export function updateErpFiscalPeriod(id, data) {
  return request({
    url: '/api/demo/erp_fiscal_period',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFiscalPeriod(id) {
  return request({
    url: `/api/demo/erp_fiscal_period/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
