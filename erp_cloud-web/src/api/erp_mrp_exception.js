import request, { toPageData } from '@/utils/request'

// 计划异常接口：erp_mrp_exception（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpExceptionList(params) {
  return request({
    url: '/api/demo/erp_mrp_exception/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpException(params) {
  return request({
    url: '/api/demo/erp_mrp_exception/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpExceptionDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_exception/${id}`,
    method: 'get'
  })
}
export function createErpMrpException(data) {
  return request({
    url: '/api/demo/erp_mrp_exception',
    method: 'post',
    data
  })
}
export function updateErpMrpException(id, data) {
  return request({
    url: '/api/demo/erp_mrp_exception',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpException(id) {
  return request({
    url: `/api/demo/erp_mrp_exception/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
