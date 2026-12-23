import request, { toPageData } from '@/utils/request'

// 保理业务接口：erp_ar_factor（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArFactorList(params) {
  return request({
    url: '/api/demo/erp_ar_factor/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArFactor(params) {
  return request({
    url: '/api/demo/erp_ar_factor/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArFactorDetail(id) {
  return request({
    url: `/api/demo/erp_ar_factor/${id}`,
    method: 'get'
  })
}
export function createErpArFactor(data) {
  return request({
    url: '/api/demo/erp_ar_factor',
    method: 'post',
    data
  })
}
export function updateErpArFactor(id, data) {
  return request({
    url: '/api/demo/erp_ar_factor',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArFactor(id) {
  return request({
    url: `/api/demo/erp_ar_factor/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
