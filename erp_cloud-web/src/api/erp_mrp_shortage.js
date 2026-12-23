import request, { toPageData } from '@/utils/request'

// 缺口清单接口：erp_mrp_shortage（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpShortageList(params) {
  return request({
    url: '/api/demo/erp_mrp_shortage/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpShortage(params) {
  return request({
    url: '/api/demo/erp_mrp_shortage/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpShortageDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_shortage/${id}`,
    method: 'get'
  })
}
export function createErpMrpShortage(data) {
  return request({
    url: '/api/demo/erp_mrp_shortage',
    method: 'post',
    data
  })
}
export function updateErpMrpShortage(id, data) {
  return request({
    url: '/api/demo/erp_mrp_shortage',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpShortage(id) {
  return request({
    url: `/api/demo/erp_mrp_shortage/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
