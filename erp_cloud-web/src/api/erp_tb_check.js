import request, { toPageData } from '@/utils/request'

// 支票管理接口：erp_tb_check（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbCheckList(params) {
  return request({
    url: '/api/demo/erp_tb_check/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbCheck(params) {
  return request({
    url: '/api/demo/erp_tb_check/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbCheckDetail(id) {
  return request({
    url: `/api/demo/erp_tb_check/${id}`,
    method: 'get'
  })
}
export function createErpTbCheck(data) {
  return request({
    url: '/api/demo/erp_tb_check',
    method: 'post',
    data
  })
}
export function updateErpTbCheck(id, data) {
  return request({
    url: '/api/demo/erp_tb_check',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbCheck(id) {
  return request({
    url: `/api/demo/erp_tb_check/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
