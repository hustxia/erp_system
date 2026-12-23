import request, { toPageData } from '@/utils/request'

// 利息计提接口：erp_tb_interest（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbInterestList(params) {
  return request({
    url: '/api/demo/erp_tb_interest/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbInterest(params) {
  return request({
    url: '/api/demo/erp_tb_interest/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbInterestDetail(id) {
  return request({
    url: `/api/demo/erp_tb_interest/${id}`,
    method: 'get'
  })
}
export function createErpTbInterest(data) {
  return request({
    url: '/api/demo/erp_tb_interest',
    method: 'post',
    data
  })
}
export function updateErpTbInterest(id, data) {
  return request({
    url: '/api/demo/erp_tb_interest',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbInterest(id) {
  return request({
    url: `/api/demo/erp_tb_interest/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
