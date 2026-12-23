import request, { toPageData } from '@/utils/request'

// 销售提成接口：erp_so_commission（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoCommissionList(params) {
  return request({
    url: '/api/demo/erp_so_commission/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoCommission(params) {
  return request({
    url: '/api/demo/erp_so_commission/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoCommissionDetail(id) {
  return request({
    url: `/api/demo/erp_so_commission/${id}`,
    method: 'get'
  })
}
export function createErpSoCommission(data) {
  return request({
    url: '/api/demo/erp_so_commission',
    method: 'post',
    data
  })
}
export function updateErpSoCommission(id, data) {
  return request({
    url: '/api/demo/erp_so_commission',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoCommission(id) {
  return request({
    url: `/api/demo/erp_so_commission/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
