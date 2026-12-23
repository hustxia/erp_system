import request, { toPageData } from '@/utils/request'

// 利润中心接口：erp_profit_center（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProfitCenterList(params) {
  return request({
    url: '/api/demo/erp_profit_center/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProfitCenter(params) {
  return request({
    url: '/api/demo/erp_profit_center/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProfitCenterDetail(id) {
  return request({
    url: `/api/demo/erp_profit_center/${id}`,
    method: 'get'
  })
}
export function createErpProfitCenter(data) {
  return request({
    url: '/api/demo/erp_profit_center',
    method: 'post',
    data
  })
}
export function updateErpProfitCenter(id, data) {
  return request({
    url: '/api/demo/erp_profit_center',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProfitCenter(id) {
  return request({
    url: `/api/demo/erp_profit_center/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
