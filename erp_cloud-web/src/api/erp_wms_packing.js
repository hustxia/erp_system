import request, { toPageData } from '@/utils/request'

// 装箱单接口：erp_wms_packing（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsPackingList(params) {
  return request({
    url: '/api/demo/erp_wms_packing/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsPacking(params) {
  return request({
    url: '/api/demo/erp_wms_packing/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsPackingDetail(id) {
  return request({
    url: `/api/demo/erp_wms_packing/${id}`,
    method: 'get'
  })
}
export function createErpWmsPacking(data) {
  return request({
    url: '/api/demo/erp_wms_packing',
    method: 'post',
    data
  })
}
export function updateErpWmsPacking(id, data) {
  return request({
    url: '/api/demo/erp_wms_packing',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsPacking(id) {
  return request({
    url: `/api/demo/erp_wms_packing/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
