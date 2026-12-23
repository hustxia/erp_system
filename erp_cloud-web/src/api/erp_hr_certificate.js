import request, { toPageData } from '@/utils/request'

// 员工证书接口：erp_hr_certificate（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrCertificateList(params) {
  return request({
    url: '/api/demo/erp_hr_certificate/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrCertificate(params) {
  return request({
    url: '/api/demo/erp_hr_certificate/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrCertificateDetail(id) {
  return request({
    url: `/api/demo/erp_hr_certificate/${id}`,
    method: 'get'
  })
}
export function createErpHrCertificate(data) {
  return request({
    url: '/api/demo/erp_hr_certificate',
    method: 'post',
    data
  })
}
export function updateErpHrCertificate(id, data) {
  return request({
    url: '/api/demo/erp_hr_certificate',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrCertificate(id) {
  return request({
    url: `/api/demo/erp_hr_certificate/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
