import request, { toPageData } from '@/utils/request'

// 授信额度接口：erp_tb_credit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbCreditList(params) {
  return request({
    url: '/api/demo/erp_tb_credit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbCredit(params) {
  return request({
    url: '/api/demo/erp_tb_credit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbCreditDetail(id) {
  return request({
    url: `/api/demo/erp_tb_credit/${id}`,
    method: 'get'
  })
}
export function createErpTbCredit(data) {
  return request({
    url: '/api/demo/erp_tb_credit',
    method: 'post',
    data
  })
}
export function updateErpTbCredit(id, data) {
  return request({
    url: '/api/demo/erp_tb_credit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbCredit(id) {
  return request({
    url: `/api/demo/erp_tb_credit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
