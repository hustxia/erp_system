import request, { toPageData } from '@/utils/request'

// 销售退货接口：erp_so_return（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoReturnList(params) {
  return request({
    url: '/api/demo/erp_so_return/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoReturn(params) {
  return request({
    url: '/api/demo/erp_so_return/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoReturnDetail(id) {
  return request({
    url: `/api/demo/erp_so_return/${id}`,
    method: 'get'
  })
}
export function createErpSoReturn(data) {
  return request({
    url: '/api/demo/erp_so_return',
    method: 'post',
    data
  })
}
export function updateErpSoReturn(id, data) {
  return request({
    url: '/api/demo/erp_so_return',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoReturn(id) {
  return request({
    url: `/api/demo/erp_so_return/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
