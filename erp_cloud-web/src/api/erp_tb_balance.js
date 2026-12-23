import request, { toPageData } from '@/utils/request'

// 账户余额接口：erp_tb_balance（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbBalanceList(params) {
  return request({
    url: '/api/demo/erp_tb_balance/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbBalance(params) {
  return request({
    url: '/api/demo/erp_tb_balance/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbBalanceDetail(id) {
  return request({
    url: `/api/demo/erp_tb_balance/${id}`,
    method: 'get'
  })
}
export function createErpTbBalance(data) {
  return request({
    url: '/api/demo/erp_tb_balance',
    method: 'post',
    data
  })
}
export function updateErpTbBalance(id, data) {
  return request({
    url: '/api/demo/erp_tb_balance',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbBalance(id) {
  return request({
    url: `/api/demo/erp_tb_balance/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
