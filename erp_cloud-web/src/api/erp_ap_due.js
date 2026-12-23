import request, { toPageData } from '@/utils/request'

// 到期应付接口：erp_ap_due（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApDueList(params) {
  return request({
    url: '/api/demo/erp_ap_due/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApDue(params) {
  return request({
    url: '/api/demo/erp_ap_due/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApDueDetail(id) {
  return request({
    url: `/api/demo/erp_ap_due/${id}`,
    method: 'get'
  })
}
export function createErpApDue(data) {
  return request({
    url: '/api/demo/erp_ap_due',
    method: 'post',
    data
  })
}
export function updateErpApDue(id, data) {
  return request({
    url: '/api/demo/erp_ap_due',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApDue(id) {
  return request({
    url: `/api/demo/erp_ap_due/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
