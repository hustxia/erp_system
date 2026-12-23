import request, { toPageData } from '@/utils/request'

// 产能计划接口：erp_mrp_capacity（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpCapacityList(params) {
  return request({
    url: '/api/demo/erp_mrp_capacity/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpCapacity(params) {
  return request({
    url: '/api/demo/erp_mrp_capacity/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpCapacityDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_capacity/${id}`,
    method: 'get'
  })
}
export function createErpMrpCapacity(data) {
  return request({
    url: '/api/demo/erp_mrp_capacity',
    method: 'post',
    data
  })
}
export function updateErpMrpCapacity(id, data) {
  return request({
    url: '/api/demo/erp_mrp_capacity',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpCapacity(id) {
  return request({
    url: `/api/demo/erp_mrp_capacity/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
