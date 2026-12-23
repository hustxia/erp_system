import request, { toPageData } from '@/utils/request'

// 应收票据接口：erp_tb_bill_receive（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbBillReceiveList(params) {
  return request({
    url: '/api/demo/erp_tb_bill_receive/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbBillReceive(params) {
  return request({
    url: '/api/demo/erp_tb_bill_receive/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbBillReceiveDetail(id) {
  return request({
    url: `/api/demo/erp_tb_bill_receive/${id}`,
    method: 'get'
  })
}
export function createErpTbBillReceive(data) {
  return request({
    url: '/api/demo/erp_tb_bill_receive',
    method: 'post',
    data
  })
}
export function updateErpTbBillReceive(id, data) {
  return request({
    url: '/api/demo/erp_tb_bill_receive',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbBillReceive(id) {
  return request({
    url: `/api/demo/erp_tb_bill_receive/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
