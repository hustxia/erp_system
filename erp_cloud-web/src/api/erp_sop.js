import request, { toPageData } from '@/utils/request'

// 作业指导书接口：erp_sop（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSopList(params) {
  return request({
    url: '/api/demo/erp_sop/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSop(params) {
  return request({
    url: '/api/demo/erp_sop/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSopDetail(id) {
  return request({
    url: `/api/demo/erp_sop/${id}`,
    method: 'get'
  })
}
export function createErpSop(data) {
  return request({
    url: '/api/demo/erp_sop',
    method: 'post',
    data
  })
}
export function updateErpSop(id, data) {
  return request({
    url: '/api/demo/erp_sop',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSop(id) {
  return request({
    url: `/api/demo/erp_sop/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
