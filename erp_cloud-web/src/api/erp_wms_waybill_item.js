import request, { toPageData } from '@/utils/request'

// 运单明细接口：erp_wms_waybill_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWmsWaybillItemList(params) {
  return request({
    url: '/api/demo/erp_wms_waybill_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWmsWaybillItem(params) {
  return request({
    url: '/api/demo/erp_wms_waybill_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWmsWaybillItemDetail(id) {
  return request({
    url: `/api/demo/erp_wms_waybill_item/${id}`,
    method: 'get'
  })
}
export function createErpWmsWaybillItem(data) {
  return request({
    url: '/api/demo/erp_wms_waybill_item',
    method: 'post',
    data
  })
}
export function updateErpWmsWaybillItem(id, data) {
  return request({
    url: '/api/demo/erp_wms_waybill_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWmsWaybillItem(id) {
  return request({
    url: `/api/demo/erp_wms_waybill_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
