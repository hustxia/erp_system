import request, { toPageData } from '@/utils/request'

// 采购运费接口：erp_po_freight（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoFreightList(params) {
  return request({
    url: '/api/demo/erp_po_freight/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoFreight(params) {
  return request({
    url: '/api/demo/erp_po_freight/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoFreightDetail(id) {
  return request({
    url: `/api/demo/erp_po_freight/${id}`,
    method: 'get'
  })
}
export function createErpPoFreight(data) {
  return request({
    url: '/api/demo/erp_po_freight',
    method: 'post',
    data
  })
}
export function updateErpPoFreight(id, data) {
  return request({
    url: '/api/demo/erp_po_freight',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoFreight(id) {
  return request({
    url: `/api/demo/erp_po_freight/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
