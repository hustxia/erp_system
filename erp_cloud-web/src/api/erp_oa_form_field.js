import request, { toPageData } from '@/utils/request'

// 表单字段接口：erp_oa_form_field（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaFormFieldList(params) {
  return request({
    url: '/api/demo/erp_oa_form_field/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaFormField(params) {
  return request({
    url: '/api/demo/erp_oa_form_field/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaFormFieldDetail(id) {
  return request({
    url: `/api/demo/erp_oa_form_field/${id}`,
    method: 'get'
  })
}
export function createErpOaFormField(data) {
  return request({
    url: '/api/demo/erp_oa_form_field',
    method: 'post',
    data
  })
}
export function updateErpOaFormField(id, data) {
  return request({
    url: '/api/demo/erp_oa_form_field',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaFormField(id) {
  return request({
    url: `/api/demo/erp_oa_form_field/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
