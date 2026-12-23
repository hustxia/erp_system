import request, { toPageData } from '@/utils/request'

// MRP运算接口：erp_mrp_run（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpRunList(params) {
  return request({
    url: '/api/demo/erp_mrp_run/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpRun(params) {
  return request({
    url: '/api/demo/erp_mrp_run/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpRunDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_run/${id}`,
    method: 'get'
  })
}
export function createErpMrpRun(data) {
  return request({
    url: '/api/demo/erp_mrp_run',
    method: 'post',
    data
  })
}
export function updateErpMrpRun(id, data) {
  return request({
    url: '/api/demo/erp_mrp_run',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpRun(id) {
  return request({
    url: `/api/demo/erp_mrp_run/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
