import request, { toPageData } from '@/utils/request'

// 销售异常接口：erp_so_exception（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoExceptionList(params) {
  return request({
    url: '/api/demo/erp_so_exception/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoException(params) {
  return request({
    url: '/api/demo/erp_so_exception/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoExceptionDetail(id) {
  return request({
    url: `/api/demo/erp_so_exception/${id}`,
    method: 'get'
  })
}
export function createErpSoException(data) {
  return request({
    url: '/api/demo/erp_so_exception',
    method: 'post',
    data
  })
}
export function updateErpSoException(id, data) {
  return request({
    url: '/api/demo/erp_so_exception',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoException(id) {
  return request({
    url: `/api/demo/erp_so_exception/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
