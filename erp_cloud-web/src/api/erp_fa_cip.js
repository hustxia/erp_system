import request, { toPageData } from '@/utils/request'

// 在建工程接口：erp_fa_cip（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaCipList(params) {
  return request({
    url: '/api/demo/erp_fa_cip/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaCip(params) {
  return request({
    url: '/api/demo/erp_fa_cip/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaCipDetail(id) {
  return request({
    url: `/api/demo/erp_fa_cip/${id}`,
    method: 'get'
  })
}
export function createErpFaCip(data) {
  return request({
    url: '/api/demo/erp_fa_cip',
    method: 'post',
    data
  })
}
export function updateErpFaCip(id, data) {
  return request({
    url: '/api/demo/erp_fa_cip',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaCip(id) {
  return request({
    url: `/api/demo/erp_fa_cip/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
