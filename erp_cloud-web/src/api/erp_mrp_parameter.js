import request, { toPageData } from '@/utils/request'

// 计划参数接口：erp_mrp_parameter（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpParameterList(params) {
  return request({
    url: '/api/demo/erp_mrp_parameter/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpParameter(params) {
  return request({
    url: '/api/demo/erp_mrp_parameter/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpParameterDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_parameter/${id}`,
    method: 'get'
  })
}
export function createErpMrpParameter(data) {
  return request({
    url: '/api/demo/erp_mrp_parameter',
    method: 'post',
    data
  })
}
export function updateErpMrpParameter(id, data) {
  return request({
    url: '/api/demo/erp_mrp_parameter',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpParameter(id) {
  return request({
    url: `/api/demo/erp_mrp_parameter/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
