import request, { toPageData } from '@/utils/request'

// 货损记录接口：erp_wms_damage（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsDamageList(params) {
  return request({
    url: '/api/demo/erp_wms_damage/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsDamage(params) {
  return request({
    url: '/api/demo/erp_wms_damage/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsDamageDetail(id) {
  return request({
    url: `/api/demo/erp_wms_damage/${id}`,
    method: 'get'
  })
}
export function createErpWmsDamage(data) {
  return request({
    url: '/api/demo/erp_wms_damage',
    method: 'post',
    data
  })
}
export function updateErpWmsDamage(id, data) {
  return request({
    url: '/api/demo/erp_wms_damage',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsDamage(id) {
  return request({
    url: `/api/demo/erp_wms_damage/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
