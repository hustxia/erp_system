import request, { toPageData } from '@/utils/request'

// 催款记录接口：erp_ar_dunning（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArDunningList(params) {
  return request({
    url: '/api/demo/erp_ar_dunning/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArDunning(params) {
  return request({
    url: '/api/demo/erp_ar_dunning/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArDunningDetail(id) {
  return request({
    url: `/api/demo/erp_ar_dunning/${id}`,
    method: 'get'
  })
}
export function createErpArDunning(data) {
  return request({
    url: '/api/demo/erp_ar_dunning',
    method: 'post',
    data
  })
}
export function updateErpArDunning(id, data) {
  return request({
    url: '/api/demo/erp_ar_dunning',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArDunning(id) {
  return request({
    url: `/api/demo/erp_ar_dunning/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
