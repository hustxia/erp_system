import request, { toPageData } from '@/utils/request'

// 工作中心产能接口：erp_workcenter_capacity（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWorkcenterCapacityList(params) {
  return request({
    url: '/api/demo/erp_workcenter_capacity/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWorkcenterCapacity(params) {
  return request({
    url: '/api/demo/erp_workcenter_capacity/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWorkcenterCapacityDetail(id) {
  return request({
    url: `/api/demo/erp_workcenter_capacity/${id}`,
    method: 'get'
  })
}
export function createErpWorkcenterCapacity(data) {
  return request({
    url: '/api/demo/erp_workcenter_capacity',
    method: 'post',
    data
  })
}
export function updateErpWorkcenterCapacity(id, data) {
  return request({
    url: '/api/demo/erp_workcenter_capacity',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWorkcenterCapacity(id) {
  return request({
    url: `/api/demo/erp_workcenter_capacity/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
