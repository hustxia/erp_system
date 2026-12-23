import request, { toPageData } from '@/utils/request'

// 报废单接口：erp_qm_scrap（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmScrapList(params) {
  return request({
    url: '/api/demo/erp_qm_scrap/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmScrap(params) {
  return request({
    url: '/api/demo/erp_qm_scrap/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmScrapDetail(id) {
  return request({
    url: `/api/demo/erp_qm_scrap/${id}`,
    method: 'get'
  })
}
export function createErpQmScrap(data) {
  return request({
    url: '/api/demo/erp_qm_scrap',
    method: 'post',
    data
  })
}
export function updateErpQmScrap(id, data) {
  return request({
    url: '/api/demo/erp_qm_scrap',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmScrap(id) {
  return request({
    url: `/api/demo/erp_qm_scrap/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
