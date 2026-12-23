import request, { toPageData } from '@/utils/request'

// 系统参数接口：erp_parameter（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpParameterList(params) {
  return request({
    url: '/api/demo/erp_parameter/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpParameter(params) {
  return request({
    url: '/api/demo/erp_parameter/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpParameterDetail(id) {
  return request({
    url: `/api/demo/erp_parameter/${id}`,
    method: 'get'
  })
}
export function createErpParameter(data) {
  return request({
    url: '/api/demo/erp_parameter',
    method: 'post',
    data
  })
}
export function updateErpParameter(id, data) {
  return request({
    url: '/api/demo/erp_parameter',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpParameter(id) {
  return request({
    url: `/api/demo/erp_parameter/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
