import request, { toPageData } from '@/utils/request'

// 预收货款接口：erp_so_advance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoAdvanceList(params) {
  return request({
    url: '/api/demo/erp_so_advance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoAdvance(params) {
  return request({
    url: '/api/demo/erp_so_advance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoAdvanceDetail(id) {
  return request({
    url: `/api/demo/erp_so_advance/${id}`,
    method: 'get'
  })
}
export function createErpSoAdvance(data) {
  return request({
    url: '/api/demo/erp_so_advance',
    method: 'post',
    data
  })
}
export function updateErpSoAdvance(id, data) {
  return request({
    url: '/api/demo/erp_so_advance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoAdvance(id) {
  return request({
    url: `/api/demo/erp_so_advance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
