import request, { toPageData } from '@/utils/request'

// 设备文档接口：erp_em_document（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmDocumentList(params) {
  return request({
    url: '/api/demo/erp_em_document/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmDocument(params) {
  return request({
    url: '/api/demo/erp_em_document/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmDocumentDetail(id) {
  return request({
    url: `/api/demo/erp_em_document/${id}`,
    method: 'get'
  })
}
export function createErpEmDocument(data) {
  return request({
    url: '/api/demo/erp_em_document',
    method: 'post',
    data
  })
}
export function updateErpEmDocument(id, data) {
  return request({
    url: '/api/demo/erp_em_document',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmDocument(id) {
  return request({
    url: `/api/demo/erp_em_document/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
