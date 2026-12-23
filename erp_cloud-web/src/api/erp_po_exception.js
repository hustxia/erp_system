import request, { toPageData } from '@/utils/request'

// 采购异常接口：erp_po_exception（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoExceptionList(params) {
  return request({
    url: '/api/demo/erp_po_exception/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoException(params) {
  return request({
    url: '/api/demo/erp_po_exception/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoExceptionDetail(id) {
  return request({
    url: `/api/demo/erp_po_exception/${id}`,
    method: 'get'
  })
}
export function createErpPoException(data) {
  return request({
    url: '/api/demo/erp_po_exception',
    method: 'post',
    data
  })
}
export function updateErpPoException(id, data) {
  return request({
    url: '/api/demo/erp_po_exception',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoException(id) {
  return request({
    url: `/api/demo/erp_po_exception/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
