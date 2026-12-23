import request, { toPageData } from '@/utils/request'

// 应收核销接口：erp_ar_offset（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArOffsetList(params) {
  return request({
    url: '/api/demo/erp_ar_offset/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArOffset(params) {
  return request({
    url: '/api/demo/erp_ar_offset/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArOffsetDetail(id) {
  return request({
    url: `/api/demo/erp_ar_offset/${id}`,
    method: 'get'
  })
}
export function createErpArOffset(data) {
  return request({
    url: '/api/demo/erp_ar_offset',
    method: 'post',
    data
  })
}
export function updateErpArOffset(id, data) {
  return request({
    url: '/api/demo/erp_ar_offset',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArOffset(id) {
  return request({
    url: `/api/demo/erp_ar_offset/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
