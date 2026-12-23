import request, { toPageData } from '@/utils/request'

// 应付争议接口：erp_ap_dispute（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApDisputeList(params) {
  return request({
    url: '/api/demo/erp_ap_dispute/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApDispute(params) {
  return request({
    url: '/api/demo/erp_ap_dispute/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApDisputeDetail(id) {
  return request({
    url: `/api/demo/erp_ap_dispute/${id}`,
    method: 'get'
  })
}
export function createErpApDispute(data) {
  return request({
    url: '/api/demo/erp_ap_dispute',
    method: 'post',
    data
  })
}
export function updateErpApDispute(id, data) {
  return request({
    url: '/api/demo/erp_ap_dispute',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApDispute(id) {
  return request({
    url: `/api/demo/erp_ap_dispute/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
