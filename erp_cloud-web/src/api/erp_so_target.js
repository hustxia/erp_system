import request, { toPageData } from '@/utils/request'

// 销售目标接口：erp_so_target（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoTargetList(params) {
  return request({
    url: '/api/demo/erp_so_target/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoTarget(params) {
  return request({
    url: '/api/demo/erp_so_target/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoTargetDetail(id) {
  return request({
    url: `/api/demo/erp_so_target/${id}`,
    method: 'get'
  })
}
export function createErpSoTarget(data) {
  return request({
    url: '/api/demo/erp_so_target',
    method: 'post',
    data
  })
}
export function updateErpSoTarget(id, data) {
  return request({
    url: '/api/demo/erp_so_target',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoTarget(id) {
  return request({
    url: `/api/demo/erp_so_target/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
