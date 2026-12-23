import request, { toPageData } from '@/utils/request'

// 省市区域接口：erp_region（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpRegionList(params) {
  return request({
    url: '/api/demo/erp_region/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpRegion(params) {
  return request({
    url: '/api/demo/erp_region/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpRegionDetail(id) {
  return request({
    url: `/api/demo/erp_region/${id}`,
    method: 'get'
  })
}
export function createErpRegion(data) {
  return request({
    url: '/api/demo/erp_region',
    method: 'post',
    data
  })
}
export function updateErpRegion(id, data) {
  return request({
    url: '/api/demo/erp_region',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpRegion(id) {
  return request({
    url: `/api/demo/erp_region/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
