import request, { toPageData } from '@/utils/request'

// 付款担保接口：erp_ap_guarantee（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApGuaranteeList(params) {
  return request({
    url: '/api/demo/erp_ap_guarantee/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApGuarantee(params) {
  return request({
    url: '/api/demo/erp_ap_guarantee/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApGuaranteeDetail(id) {
  return request({
    url: `/api/demo/erp_ap_guarantee/${id}`,
    method: 'get'
  })
}
export function createErpApGuarantee(data) {
  return request({
    url: '/api/demo/erp_ap_guarantee',
    method: 'post',
    data
  })
}
export function updateErpApGuarantee(id, data) {
  return request({
    url: '/api/demo/erp_ap_guarantee',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApGuarantee(id) {
  return request({
    url: `/api/demo/erp_ap_guarantee/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
