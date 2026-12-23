import request, { toPageData } from '@/utils/request'

// 打印模板接口：erp_print_template（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPrintTemplateList(params) {
  return request({
    url: '/api/demo/erp_print_template/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPrintTemplate(params) {
  return request({
    url: '/api/demo/erp_print_template/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPrintTemplateDetail(id) {
  return request({
    url: `/api/demo/erp_print_template/${id}`,
    method: 'get'
  })
}
export function createErpPrintTemplate(data) {
  return request({
    url: '/api/demo/erp_print_template',
    method: 'post',
    data
  })
}
export function updateErpPrintTemplate(id, data) {
  return request({
    url: '/api/demo/erp_print_template',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPrintTemplate(id) {
  return request({
    url: `/api/demo/erp_print_template/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
