import request, { toPageData } from '@/utils/request'

// 票据管理接口：erp_tb_bill_note（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpTbBillNoteList(params) {
  return request({
    url: '/api/demo/erp_tb_bill_note/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpTbBillNote(params) {
  return request({
    url: '/api/demo/erp_tb_bill_note/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpTbBillNoteDetail(id) {
  return request({
    url: `/api/demo/erp_tb_bill_note/${id}`,
    method: 'get'
  })
}
export function createErpTbBillNote(data) {
  return request({
    url: '/api/demo/erp_tb_bill_note',
    method: 'post',
    data
  })
}
export function updateErpTbBillNote(id, data) {
  return request({
    url: '/api/demo/erp_tb_bill_note',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpTbBillNote(id) {
  return request({
    url: `/api/demo/erp_tb_bill_note/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
