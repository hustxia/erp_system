import request, { toPageData } from '@/utils/request'

// 工时记录接口：erp_wo_labor（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoLaborList(params) {
  return request({
    url: '/api/demo/erp_wo_labor/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoLabor(params) {
  return request({
    url: '/api/demo/erp_wo_labor/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoLaborDetail(id) {
  return request({
    url: `/api/demo/erp_wo_labor/${id}`,
    method: 'get'
  })
}
export function createErpWoLabor(data) {
  return request({
    url: '/api/demo/erp_wo_labor',
    method: 'post',
    data
  })
}
export function updateErpWoLabor(id, data) {
  return request({
    url: '/api/demo/erp_wo_labor',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoLabor(id) {
  return request({
    url: `/api/demo/erp_wo_labor/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
