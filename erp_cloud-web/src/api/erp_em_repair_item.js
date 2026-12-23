import request, { toPageData } from '@/utils/request'

// 维修明细接口：erp_em_repair_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmRepairItemList(params) {
  return request({
    url: '/api/demo/erp_em_repair_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmRepairItem(params) {
  return request({
    url: '/api/demo/erp_em_repair_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmRepairItemDetail(id) {
  return request({
    url: `/api/demo/erp_em_repair_item/${id}`,
    method: 'get'
  })
}
export function createErpEmRepairItem(data) {
  return request({
    url: '/api/demo/erp_em_repair_item',
    method: 'post',
    data
  })
}
export function updateErpEmRepairItem(id, data) {
  return request({
    url: '/api/demo/erp_em_repair_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmRepairItem(id) {
  return request({
    url: `/api/demo/erp_em_repair_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
