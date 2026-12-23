import request, { toPageData } from '@/utils/request'

// 岗位档案接口：erp_position（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPositionList(params) {
  return request({
    url: '/api/demo/erp_position/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPosition(params) {
  return request({
    url: '/api/demo/erp_position/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPositionDetail(id) {
  return request({
    url: `/api/demo/erp_position/${id}`,
    method: 'get'
  })
}
export function createErpPosition(data) {
  return request({
    url: '/api/demo/erp_position',
    method: 'post',
    data
  })
}
export function updateErpPosition(id, data) {
  return request({
    url: '/api/demo/erp_position',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPosition(id) {
  return request({
    url: `/api/demo/erp_position/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
