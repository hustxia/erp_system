import request, { toPageData } from '@/utils/request'

// 资产变更接口：erp_fa_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaChangeList(params) {
  return request({
    url: '/api/demo/erp_fa_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaChange(params) {
  return request({
    url: '/api/demo/erp_fa_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaChangeDetail(id) {
  return request({
    url: `/api/demo/erp_fa_change/${id}`,
    method: 'get'
  })
}
export function createErpFaChange(data) {
  return request({
    url: '/api/demo/erp_fa_change',
    method: 'post',
    data
  })
}
export function updateErpFaChange(id, data) {
  return request({
    url: '/api/demo/erp_fa_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaChange(id) {
  return request({
    url: `/api/demo/erp_fa_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
