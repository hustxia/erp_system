import request, { toPageData } from '@/utils/request'

// 借项通知单接口：erp_ar_debit_note（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArDebitNoteList(params) {
  return request({
    url: '/api/demo/erp_ar_debit_note/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArDebitNote(params) {
  return request({
    url: '/api/demo/erp_ar_debit_note/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArDebitNoteDetail(id) {
  return request({
    url: `/api/demo/erp_ar_debit_note/${id}`,
    method: 'get'
  })
}
export function createErpArDebitNote(data) {
  return request({
    url: '/api/demo/erp_ar_debit_note',
    method: 'post',
    data
  })
}
export function updateErpArDebitNote(id, data) {
  return request({
    url: '/api/demo/erp_ar_debit_note',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArDebitNote(id) {
  return request({
    url: `/api/demo/erp_ar_debit_note/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
