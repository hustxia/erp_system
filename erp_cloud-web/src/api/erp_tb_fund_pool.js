import request, { toPageData } from '@/utils/request'

// 资金归集接口：erp_tb_fund_pool（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbFundPoolList(params) {
  return request({
    url: '/api/demo/erp_tb_fund_pool/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbFundPool(params) {
  return request({
    url: '/api/demo/erp_tb_fund_pool/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbFundPoolDetail(id) {
  return request({
    url: `/api/demo/erp_tb_fund_pool/${id}`,
    method: 'get'
  })
}
export function createErpTbFundPool(data) {
  return request({
    url: '/api/demo/erp_tb_fund_pool',
    method: 'post',
    data
  })
}
export function updateErpTbFundPool(id, data) {
  return request({
    url: '/api/demo/erp_tb_fund_pool',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbFundPool(id) {
  return request({
    url: `/api/demo/erp_tb_fund_pool/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
