import request, { toPageData } from '@/utils/request'

// 应收确认接口：erp_ar_confirm（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArConfirmList(params) {
  return request({
    url: '/api/demo/erp_ar_confirm/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArConfirm(params) {
  return request({
    url: '/api/demo/erp_ar_confirm/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArConfirmDetail(id) {
  return request({
    url: `/api/demo/erp_ar_confirm/${id}`,
    method: 'get'
  })
}
export function createErpArConfirm(data) {
  return request({
    url: '/api/demo/erp_ar_confirm',
    method: 'post',
    data
  })
}
export function updateErpArConfirm(id, data) {
  return request({
    url: '/api/demo/erp_ar_confirm',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArConfirm(id) {
  return request({
    url: `/api/demo/erp_ar_confirm/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
