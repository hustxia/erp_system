import request, { toPageData } from '@/utils/request'

// 工单检验接口：erp_wo_inspect（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoInspectList(params) {
  return request({
    url: '/api/demo/erp_wo_inspect/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoInspect(params) {
  return request({
    url: '/api/demo/erp_wo_inspect/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoInspectDetail(id) {
  return request({
    url: `/api/demo/erp_wo_inspect/${id}`,
    method: 'get'
  })
}
export function createErpWoInspect(data) {
  return request({
    url: '/api/demo/erp_wo_inspect',
    method: 'post',
    data
  })
}
export function updateErpWoInspect(id, data) {
  return request({
    url: '/api/demo/erp_wo_inspect',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoInspect(id) {
  return request({
    url: `/api/demo/erp_wo_inspect/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
