import request, { toPageData } from '@/utils/request'

// 外汇交易接口：erp_tb_fx（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbFxList(params) {
  return request({
    url: '/api/demo/erp_tb_fx/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbFx(params) {
  return request({
    url: '/api/demo/erp_tb_fx/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbFxDetail(id) {
  return request({
    url: `/api/demo/erp_tb_fx/${id}`,
    method: 'get'
  })
}
export function createErpTbFx(data) {
  return request({
    url: '/api/demo/erp_tb_fx',
    method: 'post',
    data
  })
}
export function updateErpTbFx(id, data) {
  return request({
    url: '/api/demo/erp_tb_fx',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbFx(id) {
  return request({
    url: `/api/demo/erp_tb_fx/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
