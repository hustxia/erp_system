import request, { toPageData } from '@/utils/request'

// 储位接口：erp_wms_bin（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsBinList(params) {
  return request({
    url: '/api/demo/erp_wms_bin/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsBin(params) {
  return request({
    url: '/api/demo/erp_wms_bin/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsBinDetail(id) {
  return request({
    url: `/api/demo/erp_wms_bin/${id}`,
    method: 'get'
  })
}
export function createErpWmsBin(data) {
  return request({
    url: '/api/demo/erp_wms_bin',
    method: 'post',
    data
  })
}
export function updateErpWmsBin(id, data) {
  return request({
    url: '/api/demo/erp_wms_bin',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsBin(id) {
  return request({
    url: `/api/demo/erp_wms_bin/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
