import request, { toPageData } from '@/utils/request'

// 派工单接口：erp_wo_dispatch（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoDispatchList(params) {
  return request({
    url: '/api/demo/erp_wo_dispatch/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoDispatch(params) {
  return request({
    url: '/api/demo/erp_wo_dispatch/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoDispatchDetail(id) {
  return request({
    url: `/api/demo/erp_wo_dispatch/${id}`,
    method: 'get'
  })
}
export function createErpWoDispatch(data) {
  return request({
    url: '/api/demo/erp_wo_dispatch',
    method: 'post',
    data
  })
}
export function updateErpWoDispatch(id, data) {
  return request({
    url: '/api/demo/erp_wo_dispatch',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoDispatch(id) {
  return request({
    url: `/api/demo/erp_wo_dispatch/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
