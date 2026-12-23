import request, { toPageData } from '@/utils/request'

// 银行付款文件接口：erp_ap_bank_file（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpApBankFileList(params) {
  return request({
    url: '/api/demo/erp_ap_bank_file/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpApBankFile(params) {
  return request({
    url: '/api/demo/erp_ap_bank_file/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpApBankFileDetail(id) {
  return request({
    url: `/api/demo/erp_ap_bank_file/${id}`,
    method: 'get'
  })
}
export function createErpApBankFile(data) {
  return request({
    url: '/api/demo/erp_ap_bank_file',
    method: 'post',
    data
  })
}
export function updateErpApBankFile(id, data) {
  return request({
    url: '/api/demo/erp_ap_bank_file',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpApBankFile(id) {
  return request({
    url: `/api/demo/erp_ap_bank_file/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
