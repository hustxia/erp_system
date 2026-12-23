import request, { toPageData } from '@/utils/request'

// 资金账户接口：erp_tb_account（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbAccountList(params) {
  return request({
    url: '/api/demo/erp_tb_account/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbAccount(params) {
  return request({
    url: '/api/demo/erp_tb_account/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbAccountDetail(id) {
  return request({
    url: `/api/demo/erp_tb_account/${id}`,
    method: 'get'
  })
}
export function createErpTbAccount(data) {
  return request({
    url: '/api/demo/erp_tb_account',
    method: 'post',
    data
  })
}
export function updateErpTbAccount(id, data) {
  return request({
    url: '/api/demo/erp_tb_account',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbAccount(id) {
  return request({
    url: `/api/demo/erp_tb_account/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
