import request, { toPageData } from '@/utils/request'

// 物料质量属性接口：erp_item_quality（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemQualityList(params) {
  return request({
    url: '/api/demo/erp_item_quality/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemQuality(params) {
  return request({
    url: '/api/demo/erp_item_quality/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemQualityDetail(id) {
  return request({
    url: `/api/demo/erp_item_quality/${id}`,
    method: 'get'
  })
}
export function createErpItemQuality(data) {
  return request({
    url: '/api/demo/erp_item_quality',
    method: 'post',
    data
  })
}
export function updateErpItemQuality(id, data) {
  return request({
    url: '/api/demo/erp_item_quality',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemQuality(id) {
  return request({
    url: `/api/demo/erp_item_quality/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
