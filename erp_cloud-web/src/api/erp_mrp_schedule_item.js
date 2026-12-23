import request, { toPageData } from '@/utils/request'

// 排程明细接口：erp_mrp_schedule_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpScheduleItemList(params) {
  return request({
    url: '/api/demo/erp_mrp_schedule_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpScheduleItem(params) {
  return request({
    url: '/api/demo/erp_mrp_schedule_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpScheduleItemDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_schedule_item/${id}`,
    method: 'get'
  })
}
export function createErpMrpScheduleItem(data) {
  return request({
    url: '/api/demo/erp_mrp_schedule_item',
    method: 'post',
    data
  })
}
export function updateErpMrpScheduleItem(id, data) {
  return request({
    url: '/api/demo/erp_mrp_schedule_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpScheduleItem(id) {
  return request({
    url: `/api/demo/erp_mrp_schedule_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
