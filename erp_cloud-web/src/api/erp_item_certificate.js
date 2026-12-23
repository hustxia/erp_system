import request, { toPageData } from '@/utils/request'

// 物料证书接口：erp_item_certificate（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemCertificateList(params) {
  return request({
    url: '/api/demo/erp_item_certificate/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemCertificate(params) {
  return request({
    url: '/api/demo/erp_item_certificate/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemCertificateDetail(id) {
  return request({
    url: `/api/demo/erp_item_certificate/${id}`,
    method: 'get'
  })
}
export function createErpItemCertificate(data) {
  return request({
    url: '/api/demo/erp_item_certificate',
    method: 'post',
    data
  })
}
export function updateErpItemCertificate(id, data) {
  return request({
    url: '/api/demo/erp_item_certificate',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemCertificate(id) {
  return request({
    url: `/api/demo/erp_item_certificate/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
