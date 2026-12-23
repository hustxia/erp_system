import request, { toPageData } from '@/utils/request'

// 不合格处置接口：erp_qm_nonconform_handle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmNonconformHandleList(params) {
  return request({
    url: '/api/demo/erp_qm_nonconform_handle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmNonconformHandle(params) {
  return request({
    url: '/api/demo/erp_qm_nonconform_handle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmNonconformHandleDetail(id) {
  return request({
    url: `/api/demo/erp_qm_nonconform_handle/${id}`,
    method: 'get'
  })
}
export function createErpQmNonconformHandle(data) {
  return request({
    url: '/api/demo/erp_qm_nonconform_handle',
    method: 'post',
    data
  })
}
export function updateErpQmNonconformHandle(id, data) {
  return request({
    url: '/api/demo/erp_qm_nonconform_handle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmNonconformHandle(id) {
  return request({
    url: `/api/demo/erp_qm_nonconform_handle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
