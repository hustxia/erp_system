import request, { toPageData } from '@/utils/request'

// 服务明细接口：erp_crm_service_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCrmServiceItemList(params) {
  return request({
    url: '/api/demo/erp_crm_service_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCrmServiceItem(params) {
  return request({
    url: '/api/demo/erp_crm_service_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCrmServiceItemDetail(id) {
  return request({
    url: `/api/demo/erp_crm_service_item/${id}`,
    method: 'get'
  })
}
export function createErpCrmServiceItem(data) {
  return request({
    url: '/api/demo/erp_crm_service_item',
    method: 'post',
    data
  })
}
export function updateErpCrmServiceItem(id, data) {
  return request({
    url: '/api/demo/erp_crm_service_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCrmServiceItem(id) {
  return request({
    url: `/api/demo/erp_crm_service_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
