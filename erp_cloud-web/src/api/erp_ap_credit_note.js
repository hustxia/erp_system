import request, { toPageData } from '@/utils/request'

// 贷项通知接口：erp_ap_credit_note（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApCreditNoteList(params) {
  return request({
    url: '/api/demo/erp_ap_credit_note/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApCreditNote(params) {
  return request({
    url: '/api/demo/erp_ap_credit_note/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApCreditNoteDetail(id) {
  return request({
    url: `/api/demo/erp_ap_credit_note/${id}`,
    method: 'get'
  })
}
export function createErpApCreditNote(data) {
  return request({
    url: '/api/demo/erp_ap_credit_note',
    method: 'post',
    data
  })
}
export function updateErpApCreditNote(id, data) {
  return request({
    url: '/api/demo/erp_ap_credit_note',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApCreditNote(id) {
  return request({
    url: `/api/demo/erp_ap_credit_note/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
