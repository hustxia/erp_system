import request, { toPageData } from '@/utils/request'

// 工艺参数接口：erp_process_param（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProcessParamList(params) {
  return request({
    url: '/api/demo/erp_process_param/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProcessParam(params) {
  return request({
    url: '/api/demo/erp_process_param/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProcessParamDetail(id) {
  return request({
    url: `/api/demo/erp_process_param/${id}`,
    method: 'get'
  })
}
export function createErpProcessParam(data) {
  return request({
    url: '/api/demo/erp_process_param',
    method: 'post',
    data
  })
}
export function updateErpProcessParam(id, data) {
  return request({
    url: '/api/demo/erp_process_param',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProcessParam(id) {
  return request({
    url: `/api/demo/erp_process_param/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
