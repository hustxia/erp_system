import request, { toPageData } from '@/utils/request'

// 资金报表接口：erp_tb_report（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbReportList(params) {
  return request({
    url: '/api/demo/erp_tb_report/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbReport(params) {
  return request({
    url: '/api/demo/erp_tb_report/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbReportDetail(id) {
  return request({
    url: `/api/demo/erp_tb_report/${id}`,
    method: 'get'
  })
}
export function createErpTbReport(data) {
  return request({
    url: '/api/demo/erp_tb_report',
    method: 'post',
    data
  })
}
export function updateErpTbReport(id, data) {
  return request({
    url: '/api/demo/erp_tb_report',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbReport(id) {
  return request({
    url: `/api/demo/erp_tb_report/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
