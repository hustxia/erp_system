import request, { toPageData } from '@/utils/request'

// 外汇头寸接口：erp_tb_fx_position（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbFxPositionList(params) {
  return request({
    url: '/api/demo/erp_tb_fx_position/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbFxPosition(params) {
  return request({
    url: '/api/demo/erp_tb_fx_position/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbFxPositionDetail(id) {
  return request({
    url: `/api/demo/erp_tb_fx_position/${id}`,
    method: 'get'
  })
}
export function createErpTbFxPosition(data) {
  return request({
    url: '/api/demo/erp_tb_fx_position',
    method: 'post',
    data
  })
}
export function updateErpTbFxPosition(id, data) {
  return request({
    url: '/api/demo/erp_tb_fx_position',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbFxPosition(id) {
  return request({
    url: `/api/demo/erp_tb_fx_position/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
