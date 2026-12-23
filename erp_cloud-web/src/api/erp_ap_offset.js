import request, { toPageData } from '@/utils/request'

// 应付核销接口：erp_ap_offset（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApOffsetList(params) {
  return request({
    url: '/api/demo/erp_ap_offset/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApOffset(params) {
  return request({
    url: '/api/demo/erp_ap_offset/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApOffsetDetail(id) {
  return request({
    url: `/api/demo/erp_ap_offset/${id}`,
    method: 'get'
  })
}
export function createErpApOffset(data) {
  return request({
    url: '/api/demo/erp_ap_offset',
    method: 'post',
    data
  })
}
export function updateErpApOffset(id, data) {
  return request({
    url: '/api/demo/erp_ap_offset',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApOffset(id) {
  return request({
    url: `/api/demo/erp_ap_offset/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
