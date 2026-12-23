import request, { toPageData } from '@/utils/request'

// 不合格品接口：erp_qm_nonconform（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmNonconformList(params) {
  return request({
    url: '/api/demo/erp_qm_nonconform/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmNonconform(params) {
  return request({
    url: '/api/demo/erp_qm_nonconform/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmNonconformDetail(id) {
  return request({
    url: `/api/demo/erp_qm_nonconform/${id}`,
    method: 'get'
  })
}
export function createErpQmNonconform(data) {
  return request({
    url: '/api/demo/erp_qm_nonconform',
    method: 'post',
    data
  })
}
export function updateErpQmNonconform(id, data) {
  return request({
    url: '/api/demo/erp_qm_nonconform',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmNonconform(id) {
  return request({
    url: `/api/demo/erp_qm_nonconform/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
