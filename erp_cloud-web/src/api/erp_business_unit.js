import request, { toPageData } from '@/utils/request'

// 业务单元接口：erp_business_unit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBusinessUnitList(params) {
  return request({
    url: '/api/demo/erp_business_unit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBusinessUnit(params) {
  return request({
    url: '/api/demo/erp_business_unit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBusinessUnitDetail(id) {
  return request({
    url: `/api/demo/erp_business_unit/${id}`,
    method: 'get'
  })
}
export function createErpBusinessUnit(data) {
  return request({
    url: '/api/demo/erp_business_unit',
    method: 'post',
    data
  })
}
export function updateErpBusinessUnit(id, data) {
  return request({
    url: '/api/demo/erp_business_unit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBusinessUnit(id) {
  return request({
    url: `/api/demo/erp_business_unit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
