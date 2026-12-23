import request, { toPageData } from '@/utils/request'

// 提醒设置接口：erp_oa_remind（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaRemindList(params) {
  return request({
    url: '/api/demo/erp_oa_remind/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaRemind(params) {
  return request({
    url: '/api/demo/erp_oa_remind/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaRemindDetail(id) {
  return request({
    url: `/api/demo/erp_oa_remind/${id}`,
    method: 'get'
  })
}
export function createErpOaRemind(data) {
  return request({
    url: '/api/demo/erp_oa_remind',
    method: 'post',
    data
  })
}
export function updateErpOaRemind(id, data) {
  return request({
    url: '/api/demo/erp_oa_remind',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaRemind(id) {
  return request({
    url: `/api/demo/erp_oa_remind/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
