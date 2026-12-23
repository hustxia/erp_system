import request, { toPageData } from '@/utils/request'

// 资产报废接口：erp_fa_scrap（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaScrapList(params) {
  return request({
    url: '/api/demo/erp_fa_scrap/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaScrap(params) {
  return request({
    url: '/api/demo/erp_fa_scrap/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaScrapDetail(id) {
  return request({
    url: `/api/demo/erp_fa_scrap/${id}`,
    method: 'get'
  })
}
export function createErpFaScrap(data) {
  return request({
    url: '/api/demo/erp_fa_scrap',
    method: 'post',
    data
  })
}
export function updateErpFaScrap(id, data) {
  return request({
    url: '/api/demo/erp_fa_scrap',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaScrap(id) {
  return request({
    url: `/api/demo/erp_fa_scrap/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
