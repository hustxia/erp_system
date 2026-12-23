import request, { toPageData } from '@/utils/request'

// 文档共享接口：erp_oa_document_share（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaDocumentShareList(params) {
  return request({
    url: '/api/demo/erp_oa_document_share/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaDocumentShare(params) {
  return request({
    url: '/api/demo/erp_oa_document_share/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaDocumentShareDetail(id) {
  return request({
    url: `/api/demo/erp_oa_document_share/${id}`,
    method: 'get'
  })
}
export function createErpOaDocumentShare(data) {
  return request({
    url: '/api/demo/erp_oa_document_share',
    method: 'post',
    data
  })
}
export function updateErpOaDocumentShare(id, data) {
  return request({
    url: '/api/demo/erp_oa_document_share',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaDocumentShare(id) {
  return request({
    url: `/api/demo/erp_oa_document_share/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
