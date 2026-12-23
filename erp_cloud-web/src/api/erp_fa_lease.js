import request, { toPageData } from '@/utils/request'

// 资产租赁接口：erp_fa_lease（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaLeaseList(params) {
  return request({
    url: '/api/demo/erp_fa_lease/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaLease(params) {
  return request({
    url: '/api/demo/erp_fa_lease/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaLeaseDetail(id) {
  return request({
    url: `/api/demo/erp_fa_lease/${id}`,
    method: 'get'
  })
}
export function createErpFaLease(data) {
  return request({
    url: '/api/demo/erp_fa_lease',
    method: 'post',
    data
  })
}
export function updateErpFaLease(id, data) {
  return request({
    url: '/api/demo/erp_fa_lease',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaLease(id) {
  return request({
    url: `/api/demo/erp_fa_lease/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
