import request, { toPageData } from '@/utils/request'

// 票据背书接口：erp_tb_bill_endorsement（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbBillEndorsementList(params) {
  return request({
    url: '/api/demo/erp_tb_bill_endorsement/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbBillEndorsement(params) {
  return request({
    url: '/api/demo/erp_tb_bill_endorsement/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbBillEndorsementDetail(id) {
  return request({
    url: `/api/demo/erp_tb_bill_endorsement/${id}`,
    method: 'get'
  })
}
export function createErpTbBillEndorsement(data) {
  return request({
    url: '/api/demo/erp_tb_bill_endorsement',
    method: 'post',
    data
  })
}
export function updateErpTbBillEndorsement(id, data) {
  return request({
    url: '/api/demo/erp_tb_bill_endorsement',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbBillEndorsement(id) {
  return request({
    url: `/api/demo/erp_tb_bill_endorsement/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
