import request, { toPageData } from '@/utils/request'

// 减值准备接口：erp_fa_impairment（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaImpairmentList(params) {
  return request({
    url: '/api/demo/erp_fa_impairment/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaImpairment(params) {
  return request({
    url: '/api/demo/erp_fa_impairment/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaImpairmentDetail(id) {
  return request({
    url: `/api/demo/erp_fa_impairment/${id}`,
    method: 'get'
  })
}
export function createErpFaImpairment(data) {
  return request({
    url: '/api/demo/erp_fa_impairment',
    method: 'post',
    data
  })
}
export function updateErpFaImpairment(id, data) {
  return request({
    url: '/api/demo/erp_fa_impairment',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaImpairment(id) {
  return request({
    url: `/api/demo/erp_fa_impairment/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
