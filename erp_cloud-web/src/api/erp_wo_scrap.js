import request, { toPageData } from '@/utils/request'

// 不良报废接口：erp_wo_scrap（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoScrapList(params) {
  return request({
    url: '/api/demo/erp_wo_scrap/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoScrap(params) {
  return request({
    url: '/api/demo/erp_wo_scrap/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoScrapDetail(id) {
  return request({
    url: `/api/demo/erp_wo_scrap/${id}`,
    method: 'get'
  })
}
export function createErpWoScrap(data) {
  return request({
    url: '/api/demo/erp_wo_scrap',
    method: 'post',
    data
  })
}
export function updateErpWoScrap(id, data) {
  return request({
    url: '/api/demo/erp_wo_scrap',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoScrap(id) {
  return request({
    url: `/api/demo/erp_wo_scrap/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
