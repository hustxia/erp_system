import request, { toPageData } from '@/utils/request'

// 销售变更接口：erp_so_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoChangeList(params) {
  return request({
    url: '/api/demo/erp_so_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoChange(params) {
  return request({
    url: '/api/demo/erp_so_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoChangeDetail(id) {
  return request({
    url: `/api/demo/erp_so_change/${id}`,
    method: 'get'
  })
}
export function createErpSoChange(data) {
  return request({
    url: '/api/demo/erp_so_change',
    method: 'post',
    data
  })
}
export function updateErpSoChange(id, data) {
  return request({
    url: '/api/demo/erp_so_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoChange(id) {
  return request({
    url: `/api/demo/erp_so_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
