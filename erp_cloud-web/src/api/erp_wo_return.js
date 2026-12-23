import request, { toPageData } from '@/utils/request'

// 工单退料接口：erp_wo_return（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoReturnList(params) {
  return request({
    url: '/api/demo/erp_wo_return/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoReturn(params) {
  return request({
    url: '/api/demo/erp_wo_return/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoReturnDetail(id) {
  return request({
    url: `/api/demo/erp_wo_return/${id}`,
    method: 'get'
  })
}
export function createErpWoReturn(data) {
  return request({
    url: '/api/demo/erp_wo_return',
    method: 'post',
    data
  })
}
export function updateErpWoReturn(id, data) {
  return request({
    url: '/api/demo/erp_wo_return',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoReturn(id) {
  return request({
    url: `/api/demo/erp_wo_return/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
