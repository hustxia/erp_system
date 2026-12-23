import request, { toPageData } from '@/utils/request'

// 应收争议接口：erp_ar_dispute（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArDisputeList(params) {
  return request({
    url: '/api/demo/erp_ar_dispute/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArDispute(params) {
  return request({
    url: '/api/demo/erp_ar_dispute/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArDisputeDetail(id) {
  return request({
    url: `/api/demo/erp_ar_dispute/${id}`,
    method: 'get'
  })
}
export function createErpArDispute(data) {
  return request({
    url: '/api/demo/erp_ar_dispute',
    method: 'post',
    data
  })
}
export function updateErpArDispute(id, data) {
  return request({
    url: '/api/demo/erp_ar_dispute',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArDispute(id) {
  return request({
    url: `/api/demo/erp_ar_dispute/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
