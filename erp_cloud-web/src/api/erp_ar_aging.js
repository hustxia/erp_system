import request, { toPageData } from '@/utils/request'

// 应收账龄接口：erp_ar_aging（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArAgingList(params) {
  return request({
    url: '/api/demo/erp_ar_aging/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArAging(params) {
  return request({
    url: '/api/demo/erp_ar_aging/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArAgingDetail(id) {
  return request({
    url: `/api/demo/erp_ar_aging/${id}`,
    method: 'get'
  })
}
export function createErpArAging(data) {
  return request({
    url: '/api/demo/erp_ar_aging',
    method: 'post',
    data
  })
}
export function updateErpArAging(id, data) {
  return request({
    url: '/api/demo/erp_ar_aging',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArAging(id) {
  return request({
    url: `/api/demo/erp_ar_aging/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
