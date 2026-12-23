import request, { toPageData } from '@/utils/request'

// 单据类型接口：erp_document_type（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpDocumentTypeList(params) {
  return request({
    url: '/api/demo/erp_document_type/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpDocumentType(params) {
  return request({
    url: '/api/demo/erp_document_type/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpDocumentTypeDetail(id) {
  return request({
    url: `/api/demo/erp_document_type/${id}`,
    method: 'get'
  })
}
export function createErpDocumentType(data) {
  return request({
    url: '/api/demo/erp_document_type',
    method: 'post',
    data
  })
}
export function updateErpDocumentType(id, data) {
  return request({
    url: '/api/demo/erp_document_type',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpDocumentType(id) {
  return request({
    url: `/api/demo/erp_document_type/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
