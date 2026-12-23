import request, { toPageData } from '@/utils/request'

// 询价单接口：erp_po_rfq（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoRfqList(params) {
  return request({
    url: '/api/demo/erp_po_rfq/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoRfq(params) {
  return request({
    url: '/api/demo/erp_po_rfq/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoRfqDetail(id) {
  return request({
    url: `/api/demo/erp_po_rfq/${id}`,
    method: 'get'
  })
}
export function createErpPoRfq(data) {
  return request({
    url: '/api/demo/erp_po_rfq',
    method: 'post',
    data
  })
}
export function updateErpPoRfq(id, data) {
  return request({
    url: '/api/demo/erp_po_rfq',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoRfq(id) {
  return request({
    url: `/api/demo/erp_po_rfq/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
