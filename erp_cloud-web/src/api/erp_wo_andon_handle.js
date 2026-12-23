import request, { toPageData } from '@/utils/request'

// 安灯处理接口：erp_wo_andon_handle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoAndonHandleList(params) {
  return request({
    url: '/api/demo/erp_wo_andon_handle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoAndonHandle(params) {
  return request({
    url: '/api/demo/erp_wo_andon_handle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoAndonHandleDetail(id) {
  return request({
    url: `/api/demo/erp_wo_andon_handle/${id}`,
    method: 'get'
  })
}
export function createErpWoAndonHandle(data) {
  return request({
    url: '/api/demo/erp_wo_andon_handle',
    method: 'post',
    data
  })
}
export function updateErpWoAndonHandle(id, data) {
  return request({
    url: '/api/demo/erp_wo_andon_handle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoAndonHandle(id) {
  return request({
    url: `/api/demo/erp_wo_andon_handle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
