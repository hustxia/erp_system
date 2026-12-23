import request, { toPageData } from '@/utils/request'

// 计量单位接口：erp_unit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpUnitList(params) {
  return request({
    url: '/api/demo/erp_unit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpUnit(params) {
  return request({
    url: '/api/demo/erp_unit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpUnitDetail(id) {
  return request({
    url: `/api/demo/erp_unit/${id}`,
    method: 'get'
  })
}
export function createErpUnit(data) {
  return request({
    url: '/api/demo/erp_unit',
    method: 'post',
    data
  })
}
export function updateErpUnit(id, data) {
  return request({
    url: '/api/demo/erp_unit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpUnit(id) {
  return request({
    url: `/api/demo/erp_unit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
