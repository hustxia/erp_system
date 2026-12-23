import request, { toPageData } from '@/utils/request'

// 交期提醒接口：erp_po_remind（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoRemindList(params) {
  return request({
    url: '/api/demo/erp_po_remind/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoRemind(params) {
  return request({
    url: '/api/demo/erp_po_remind/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoRemindDetail(id) {
  return request({
    url: `/api/demo/erp_po_remind/${id}`,
    method: 'get'
  })
}
export function createErpPoRemind(data) {
  return request({
    url: '/api/demo/erp_po_remind',
    method: 'post',
    data
  })
}
export function updateErpPoRemind(id, data) {
  return request({
    url: '/api/demo/erp_po_remind',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoRemind(id) {
  return request({
    url: `/api/demo/erp_po_remind/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
