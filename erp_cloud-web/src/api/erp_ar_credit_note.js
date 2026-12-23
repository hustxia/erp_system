import request, { toPageData } from '@/utils/request'

// 贷项通知单接口：erp_ar_credit_note（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArCreditNoteList(params) {
  return request({
    url: '/api/demo/erp_ar_credit_note/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArCreditNote(params) {
  return request({
    url: '/api/demo/erp_ar_credit_note/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArCreditNoteDetail(id) {
  return request({
    url: `/api/demo/erp_ar_credit_note/${id}`,
    method: 'get'
  })
}
export function createErpArCreditNote(data) {
  return request({
    url: '/api/demo/erp_ar_credit_note',
    method: 'post',
    data
  })
}
export function updateErpArCreditNote(id, data) {
  return request({
    url: '/api/demo/erp_ar_credit_note',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArCreditNote(id) {
  return request({
    url: `/api/demo/erp_ar_credit_note/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
