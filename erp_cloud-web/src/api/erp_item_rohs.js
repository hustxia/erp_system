import request, { toPageData } from '@/utils/request'

// 环保合规接口：erp_item_rohs（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemRohsList(params) {
  return request({
    url: '/api/demo/erp_item_rohs/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemRohs(params) {
  return request({
    url: '/api/demo/erp_item_rohs/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemRohsDetail(id) {
  return request({
    url: `/api/demo/erp_item_rohs/${id}`,
    method: 'get'
  })
}
export function createErpItemRohs(data) {
  return request({
    url: '/api/demo/erp_item_rohs',
    method: 'post',
    data
  })
}
export function updateErpItemRohs(id, data) {
  return request({
    url: '/api/demo/erp_item_rohs',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemRohs(id) {
  return request({
    url: `/api/demo/erp_item_rohs/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
