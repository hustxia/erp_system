import request, { toPageData } from '@/utils/request'

// 上架单接口：erp_wms_putaway（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsPutawayList(params) {
  return request({
    url: '/api/demo/erp_wms_putaway/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsPutaway(params) {
  return request({
    url: '/api/demo/erp_wms_putaway/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsPutawayDetail(id) {
  return request({
    url: `/api/demo/erp_wms_putaway/${id}`,
    method: 'get'
  })
}
export function createErpWmsPutaway(data) {
  return request({
    url: '/api/demo/erp_wms_putaway',
    method: 'post',
    data
  })
}
export function updateErpWmsPutaway(id, data) {
  return request({
    url: '/api/demo/erp_wms_putaway',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsPutaway(id) {
  return request({
    url: `/api/demo/erp_wms_putaway/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
