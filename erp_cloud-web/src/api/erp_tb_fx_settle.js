import request, { toPageData } from '@/utils/request'

// 外汇结算接口：erp_tb_fx_settle（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbFxSettleList(params) {
  return request({
    url: '/api/demo/erp_tb_fx_settle/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbFxSettle(params) {
  return request({
    url: '/api/demo/erp_tb_fx_settle/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbFxSettleDetail(id) {
  return request({
    url: `/api/demo/erp_tb_fx_settle/${id}`,
    method: 'get'
  })
}
export function createErpTbFxSettle(data) {
  return request({
    url: '/api/demo/erp_tb_fx_settle',
    method: 'post',
    data
  })
}
export function updateErpTbFxSettle(id, data) {
  return request({
    url: '/api/demo/erp_tb_fx_settle',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbFxSettle(id) {
  return request({
    url: `/api/demo/erp_tb_fx_settle/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
