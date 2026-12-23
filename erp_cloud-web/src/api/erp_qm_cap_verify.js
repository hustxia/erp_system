import request, { toPageData } from '@/utils/request'

// 效果验证接口：erp_qm_cap_verify（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmCapVerifyList(params) {
  return request({
    url: '/api/demo/erp_qm_cap_verify/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmCapVerify(params) {
  return request({
    url: '/api/demo/erp_qm_cap_verify/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmCapVerifyDetail(id) {
  return request({
    url: `/api/demo/erp_qm_cap_verify/${id}`,
    method: 'get'
  })
}
export function createErpQmCapVerify(data) {
  return request({
    url: '/api/demo/erp_qm_cap_verify',
    method: 'post',
    data
  })
}
export function updateErpQmCapVerify(id, data) {
  return request({
    url: '/api/demo/erp_qm_cap_verify',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmCapVerify(id) {
  return request({
    url: `/api/demo/erp_qm_cap_verify/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
