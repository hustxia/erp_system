import request, { toPageData } from '@/utils/request'

// 保管人接口：erp_fa_custodian（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaCustodianList(params) {
  return request({
    url: '/api/demo/erp_fa_custodian/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaCustodian(params) {
  return request({
    url: '/api/demo/erp_fa_custodian/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaCustodianDetail(id) {
  return request({
    url: `/api/demo/erp_fa_custodian/${id}`,
    method: 'get'
  })
}
export function createErpFaCustodian(data) {
  return request({
    url: '/api/demo/erp_fa_custodian',
    method: 'post',
    data
  })
}
export function updateErpFaCustodian(id, data) {
  return request({
    url: '/api/demo/erp_fa_custodian',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaCustodian(id) {
  return request({
    url: `/api/demo/erp_fa_custodian/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
