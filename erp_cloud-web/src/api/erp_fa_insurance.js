import request, { toPageData } from '@/utils/request'

// 资产保险接口：erp_fa_insurance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaInsuranceList(params) {
  return request({
    url: '/api/demo/erp_fa_insurance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaInsurance(params) {
  return request({
    url: '/api/demo/erp_fa_insurance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaInsuranceDetail(id) {
  return request({
    url: `/api/demo/erp_fa_insurance/${id}`,
    method: 'get'
  })
}
export function createErpFaInsurance(data) {
  return request({
    url: '/api/demo/erp_fa_insurance',
    method: 'post',
    data
  })
}
export function updateErpFaInsurance(id, data) {
  return request({
    url: '/api/demo/erp_fa_insurance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaInsurance(id) {
  return request({
    url: `/api/demo/erp_fa_insurance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
