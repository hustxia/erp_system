import request, { toPageData } from '@/utils/request'

// 用印申请接口：erp_oa_seal（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaSealList(params) {
  return request({
    url: '/api/demo/erp_oa_seal/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaSeal(params) {
  return request({
    url: '/api/demo/erp_oa_seal/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaSealDetail(id) {
  return request({
    url: `/api/demo/erp_oa_seal/${id}`,
    method: 'get'
  })
}
export function createErpOaSeal(data) {
  return request({
    url: '/api/demo/erp_oa_seal',
    method: 'post',
    data
  })
}
export function updateErpOaSeal(id, data) {
  return request({
    url: '/api/demo/erp_oa_seal',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaSeal(id) {
  return request({
    url: `/api/demo/erp_oa_seal/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
