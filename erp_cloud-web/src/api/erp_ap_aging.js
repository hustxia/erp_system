import request, { toPageData } from '@/utils/request'

// 应付账龄接口：erp_ap_aging（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApAgingList(params) {
  return request({
    url: '/api/demo/erp_ap_aging/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApAging(params) {
  return request({
    url: '/api/demo/erp_ap_aging/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApAgingDetail(id) {
  return request({
    url: `/api/demo/erp_ap_aging/${id}`,
    method: 'get'
  })
}
export function createErpApAging(data) {
  return request({
    url: '/api/demo/erp_ap_aging',
    method: 'post',
    data
  })
}
export function updateErpApAging(id, data) {
  return request({
    url: '/api/demo/erp_ap_aging',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApAging(id) {
  return request({
    url: `/api/demo/erp_ap_aging/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
