import request, { toPageData } from '@/utils/request'

// 资金收入接口：erp_tb_receipt（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbReceiptList(params) {
  return request({
    url: '/api/demo/erp_tb_receipt/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbReceipt(params) {
  return request({
    url: '/api/demo/erp_tb_receipt/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbReceiptDetail(id) {
  return request({
    url: `/api/demo/erp_tb_receipt/${id}`,
    method: 'get'
  })
}
export function createErpTbReceipt(data) {
  return request({
    url: '/api/demo/erp_tb_receipt',
    method: 'post',
    data
  })
}
export function updateErpTbReceipt(id, data) {
  return request({
    url: '/api/demo/erp_tb_receipt',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbReceipt(id) {
  return request({
    url: `/api/demo/erp_tb_receipt/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
