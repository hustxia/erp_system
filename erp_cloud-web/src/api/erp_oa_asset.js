import request, { toPageData } from '@/utils/request'

// 资产领用接口：erp_oa_asset（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaAssetList(params) {
  return request({
    url: '/api/demo/erp_oa_asset/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaAsset(params) {
  return request({
    url: '/api/demo/erp_oa_asset/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaAssetDetail(id) {
  return request({
    url: `/api/demo/erp_oa_asset/${id}`,
    method: 'get'
  })
}
export function createErpOaAsset(data) {
  return request({
    url: '/api/demo/erp_oa_asset',
    method: 'post',
    data
  })
}
export function updateErpOaAsset(id, data) {
  return request({
    url: '/api/demo/erp_oa_asset',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaAsset(id) {
  return request({
    url: `/api/demo/erp_oa_asset/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
