import request, { toPageData } from '@/utils/request'

// 采购质检接口：erp_po_quality（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoQualityList(params) {
  return request({
    url: '/api/demo/erp_po_quality/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoQuality(params) {
  return request({
    url: '/api/demo/erp_po_quality/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoQualityDetail(id) {
  return request({
    url: `/api/demo/erp_po_quality/${id}`,
    method: 'get'
  })
}
export function createErpPoQuality(data) {
  return request({
    url: '/api/demo/erp_po_quality',
    method: 'post',
    data
  })
}
export function updateErpPoQuality(id, data) {
  return request({
    url: '/api/demo/erp_po_quality',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoQuality(id) {
  return request({
    url: `/api/demo/erp_po_quality/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
