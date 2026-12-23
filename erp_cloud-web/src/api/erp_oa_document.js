import request, { toPageData } from '@/utils/request'

// 文档管理接口：erp_oa_document（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaDocumentList(params) {
  return request({
    url: '/api/demo/erp_oa_document/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaDocument(params) {
  return request({
    url: '/api/demo/erp_oa_document/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaDocumentDetail(id) {
  return request({
    url: `/api/demo/erp_oa_document/${id}`,
    method: 'get'
  })
}
export function createErpOaDocument(data) {
  return request({
    url: '/api/demo/erp_oa_document',
    method: 'post',
    data
  })
}
export function updateErpOaDocument(id, data) {
  return request({
    url: '/api/demo/erp_oa_document',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaDocument(id) {
  return request({
    url: `/api/demo/erp_oa_document/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
