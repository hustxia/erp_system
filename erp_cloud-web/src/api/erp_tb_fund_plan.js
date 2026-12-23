import request, { toPageData } from '@/utils/request'

// 资金计划接口：erp_tb_fund_plan（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbFundPlanList(params) {
  return request({
    url: '/api/demo/erp_tb_fund_plan/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbFundPlan(params) {
  return request({
    url: '/api/demo/erp_tb_fund_plan/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbFundPlanDetail(id) {
  return request({
    url: `/api/demo/erp_tb_fund_plan/${id}`,
    method: 'get'
  })
}
export function createErpTbFundPlan(data) {
  return request({
    url: '/api/demo/erp_tb_fund_plan',
    method: 'post',
    data
  })
}
export function updateErpTbFundPlan(id, data) {
  return request({
    url: '/api/demo/erp_tb_fund_plan',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbFundPlan(id) {
  return request({
    url: `/api/demo/erp_tb_fund_plan/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
