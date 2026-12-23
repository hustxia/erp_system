import request, { toPageData } from '@/utils/request'

// 发货提醒接口：erp_so_remind（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoRemindList(params) {
  return request({
    url: '/api/demo/erp_so_remind/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoRemind(params) {
  return request({
    url: '/api/demo/erp_so_remind/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoRemindDetail(id) {
  return request({
    url: `/api/demo/erp_so_remind/${id}`,
    method: 'get'
  })
}
export function createErpSoRemind(data) {
  return request({
    url: '/api/demo/erp_so_remind',
    method: 'post',
    data
  })
}
export function updateErpSoRemind(id, data) {
  return request({
    url: '/api/demo/erp_so_remind',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoRemind(id) {
  return request({
    url: `/api/demo/erp_so_remind/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
