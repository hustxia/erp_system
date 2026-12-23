import request, { toPageData } from '@/utils/request'

// 体系证书接口：erp_qm_cert（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmCertList(params) {
  return request({
    url: '/api/demo/erp_qm_cert/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmCert(params) {
  return request({
    url: '/api/demo/erp_qm_cert/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmCertDetail(id) {
  return request({
    url: `/api/demo/erp_qm_cert/${id}`,
    method: 'get'
  })
}
export function createErpQmCert(data) {
  return request({
    url: '/api/demo/erp_qm_cert',
    method: 'post',
    data
  })
}
export function updateErpQmCert(id, data) {
  return request({
    url: '/api/demo/erp_qm_cert',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmCert(id) {
  return request({
    url: `/api/demo/erp_qm_cert/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
