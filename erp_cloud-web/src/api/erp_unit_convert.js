import request, { toPageData } from '@/utils/request'

// 单位换算接口：erp_unit_convert（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpUnitConvertList(params) {
  return request({
    url: '/api/demo/erp_unit_convert/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpUnitConvert(params) {
  return request({
    url: '/api/demo/erp_unit_convert/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpUnitConvertDetail(id) {
  return request({
    url: `/api/demo/erp_unit_convert/${id}`,
    method: 'get'
  })
}
export function createErpUnitConvert(data) {
  return request({
    url: '/api/demo/erp_unit_convert',
    method: 'post',
    data
  })
}
export function updateErpUnitConvert(id, data) {
  return request({
    url: '/api/demo/erp_unit_convert',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpUnitConvert(id) {
  return request({
    url: `/api/demo/erp_unit_convert/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
