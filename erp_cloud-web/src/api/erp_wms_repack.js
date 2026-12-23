import request, { toPageData } from '@/utils/request'

// 复核打包接口：erp_wms_repack（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsRepackList(params) {
  return request({
    url: '/api/demo/erp_wms_repack/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsRepack(params) {
  return request({
    url: '/api/demo/erp_wms_repack/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsRepackDetail(id) {
  return request({
    url: `/api/demo/erp_wms_repack/${id}`,
    method: 'get'
  })
}
export function createErpWmsRepack(data) {
  return request({
    url: '/api/demo/erp_wms_repack',
    method: 'post',
    data
  })
}
export function updateErpWmsRepack(id, data) {
  return request({
    url: '/api/demo/erp_wms_repack',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsRepack(id) {
  return request({
    url: `/api/demo/erp_wms_repack/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
