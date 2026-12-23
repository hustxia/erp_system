import request, { toPageData } from '@/utils/request'

// 预收款接口：erp_ar_advance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArAdvanceList(params) {
  return request({
    url: '/api/demo/erp_ar_advance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArAdvance(params) {
  return request({
    url: '/api/demo/erp_ar_advance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArAdvanceDetail(id) {
  return request({
    url: `/api/demo/erp_ar_advance/${id}`,
    method: 'get'
  })
}
export function createErpArAdvance(data) {
  return request({
    url: '/api/demo/erp_ar_advance',
    method: 'post',
    data
  })
}
export function updateErpArAdvance(id, data) {
  return request({
    url: '/api/demo/erp_ar_advance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArAdvance(id) {
  return request({
    url: `/api/demo/erp_ar_advance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
