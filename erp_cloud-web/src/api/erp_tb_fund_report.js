import request, { toPageData } from '@/utils/request'

// 资金日报接口：erp_tb_fund_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbFundReportList(params) {
  return request({
    url: '/api/demo/erp_tb_fund_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbFundReport(params) {
  return request({
    url: '/api/demo/erp_tb_fund_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbFundReportDetail(id) {
  return request({
    url: `/api/demo/erp_tb_fund_report/${id}`,
    method: 'get'
  })
}
export function createErpTbFundReport(data) {
  return request({
    url: '/api/demo/erp_tb_fund_report',
    method: 'post',
    data
  })
}
export function updateErpTbFundReport(id, data) {
  return request({
    url: '/api/demo/erp_tb_fund_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbFundReport(id) {
  return request({
    url: `/api/demo/erp_tb_fund_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
