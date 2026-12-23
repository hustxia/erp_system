import request, { toPageData } from '@/utils/request'

// 到期提醒接口：erp_ap_remind（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApRemindList(params) {
  return request({
    url: '/api/demo/erp_ap_remind/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApRemind(params) {
  return request({
    url: '/api/demo/erp_ap_remind/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApRemindDetail(id) {
  return request({
    url: `/api/demo/erp_ap_remind/${id}`,
    method: 'get'
  })
}
export function createErpApRemind(data) {
  return request({
    url: '/api/demo/erp_ap_remind',
    method: 'post',
    data
  })
}
export function updateErpApRemind(id, data) {
  return request({
    url: '/api/demo/erp_ap_remind',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApRemind(id) {
  return request({
    url: `/api/demo/erp_ap_remind/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
