import request, { toPageData } from '@/utils/request'

// 应付账龄明细接口：erp_ap_aging_detail（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApAgingDetailList(params) {
  return request({
    url: '/api/demo/erp_ap_aging_detail/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApAgingDetail(params) {
  return request({
    url: '/api/demo/erp_ap_aging_detail/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApAgingDetailDetail(id) {
  return request({
    url: `/api/demo/erp_ap_aging_detail/${id}`,
    method: 'get'
  })
}
export function createErpApAgingDetail(data) {
  return request({
    url: '/api/demo/erp_ap_aging_detail',
    method: 'post',
    data
  })
}
export function updateErpApAgingDetail(id, data) {
  return request({
    url: '/api/demo/erp_ap_aging_detail',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApAgingDetail(id) {
  return request({
    url: `/api/demo/erp_ap_aging_detail/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
