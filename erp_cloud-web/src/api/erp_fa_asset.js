import request, { toPageData } from '@/utils/request'

// 资产卡片接口：erp_fa_asset（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaAssetList(params) {
  return request({
    url: '/api/demo/erp_fa_asset/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaAsset(params) {
  return request({
    url: '/api/demo/erp_fa_asset/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaAssetDetail(id) {
  return request({
    url: `/api/demo/erp_fa_asset/${id}`,
    method: 'get'
  })
}
export function createErpFaAsset(data) {
  return request({
    url: '/api/demo/erp_fa_asset',
    method: 'post',
    data
  })
}
export function updateErpFaAsset(id, data) {
  return request({
    url: '/api/demo/erp_fa_asset',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaAsset(id) {
  return request({
    url: `/api/demo/erp_fa_asset/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
