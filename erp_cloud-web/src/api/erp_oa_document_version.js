import request, { toPageData } from '@/utils/request'

// 文档版本接口：erp_oa_document_version（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaDocumentVersionList(params) {
  return request({
    url: '/api/demo/erp_oa_document_version/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaDocumentVersion(params) {
  return request({
    url: '/api/demo/erp_oa_document_version/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaDocumentVersionDetail(id) {
  return request({
    url: `/api/demo/erp_oa_document_version/${id}`,
    method: 'get'
  })
}
export function createErpOaDocumentVersion(data) {
  return request({
    url: '/api/demo/erp_oa_document_version',
    method: 'post',
    data
  })
}
export function updateErpOaDocumentVersion(id, data) {
  return request({
    url: '/api/demo/erp_oa_document_version',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaDocumentVersion(id) {
  return request({
    url: `/api/demo/erp_oa_document_version/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
