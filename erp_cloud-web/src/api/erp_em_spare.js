import request, { toPageData } from '@/utils/request'

// 备件档案接口：erp_em_spare（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmSpareList(params) {
  return request({
    url: '/api/demo/erp_em_spare/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmSpare(params) {
  return request({
    url: '/api/demo/erp_em_spare/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmSpareDetail(id) {
  return request({
    url: `/api/demo/erp_em_spare/${id}`,
    method: 'get'
  })
}
export function createErpEmSpare(data) {
  return request({
    url: '/api/demo/erp_em_spare',
    method: 'post',
    data
  })
}
export function updateErpEmSpare(id, data) {
  return request({
    url: '/api/demo/erp_em_spare',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmSpare(id) {
  return request({
    url: `/api/demo/erp_em_spare/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
