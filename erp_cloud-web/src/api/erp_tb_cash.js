import request, { toPageData } from '@/utils/request'

// 现金日记账接口：erp_tb_cash（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbCashList(params) {
  return request({
    url: '/api/demo/erp_tb_cash/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbCash(params) {
  return request({
    url: '/api/demo/erp_tb_cash/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbCashDetail(id) {
  return request({
    url: `/api/demo/erp_tb_cash/${id}`,
    method: 'get'
  })
}
export function createErpTbCash(data) {
  return request({
    url: '/api/demo/erp_tb_cash',
    method: 'post',
    data
  })
}
export function updateErpTbCash(id, data) {
  return request({
    url: '/api/demo/erp_tb_cash',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbCash(id) {
  return request({
    url: `/api/demo/erp_tb_cash/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
