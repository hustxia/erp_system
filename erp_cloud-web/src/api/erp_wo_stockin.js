import request, { toPageData } from '@/utils/request'

// 成品入库接口：erp_wo_stockin（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoStockinList(params) {
  return request({
    url: '/api/demo/erp_wo_stockin/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoStockin(params) {
  return request({
    url: '/api/demo/erp_wo_stockin/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoStockinDetail(id) {
  return request({
    url: `/api/demo/erp_wo_stockin/${id}`,
    method: 'get'
  })
}
export function createErpWoStockin(data) {
  return request({
    url: '/api/demo/erp_wo_stockin',
    method: 'post',
    data
  })
}
export function updateErpWoStockin(id, data) {
  return request({
    url: '/api/demo/erp_wo_stockin',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoStockin(id) {
  return request({
    url: `/api/demo/erp_wo_stockin/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
