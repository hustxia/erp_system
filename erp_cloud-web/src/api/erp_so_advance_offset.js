import request, { toPageData } from '@/utils/request'

// 预收核销接口：erp_so_advance_offset（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoAdvanceOffsetList(params) {
  return request({
    url: '/api/demo/erp_so_advance_offset/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoAdvanceOffset(params) {
  return request({
    url: '/api/demo/erp_so_advance_offset/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoAdvanceOffsetDetail(id) {
  return request({
    url: `/api/demo/erp_so_advance_offset/${id}`,
    method: 'get'
  })
}
export function createErpSoAdvanceOffset(data) {
  return request({
    url: '/api/demo/erp_so_advance_offset',
    method: 'post',
    data
  })
}
export function updateErpSoAdvanceOffset(id, data) {
  return request({
    url: '/api/demo/erp_so_advance_offset',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoAdvanceOffset(id) {
  return request({
    url: `/api/demo/erp_so_advance_offset/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
