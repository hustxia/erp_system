import request, { toPageData } from '@/utils/request'

// 物料文档接口：erp_item_document（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemDocumentList(params) {
  return request({
    url: '/api/demo/erp_item_document/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemDocument(params) {
  return request({
    url: '/api/demo/erp_item_document/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemDocumentDetail(id) {
  return request({
    url: `/api/demo/erp_item_document/${id}`,
    method: 'get'
  })
}
export function createErpItemDocument(data) {
  return request({
    url: '/api/demo/erp_item_document',
    method: 'post',
    data
  })
}
export function updateErpItemDocument(id, data) {
  return request({
    url: '/api/demo/erp_item_document',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemDocument(id) {
  return request({
    url: `/api/demo/erp_item_document/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
