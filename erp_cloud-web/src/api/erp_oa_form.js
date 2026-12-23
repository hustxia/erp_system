import request, { toPageData } from '@/utils/request'

// 表单定义接口：erp_oa_form（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaFormList(params) {
  return request({
    url: '/api/demo/erp_oa_form/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaForm(params) {
  return request({
    url: '/api/demo/erp_oa_form/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaFormDetail(id) {
  return request({
    url: `/api/demo/erp_oa_form/${id}`,
    method: 'get'
  })
}
export function createErpOaForm(data) {
  return request({
    url: '/api/demo/erp_oa_form',
    method: 'post',
    data
  })
}
export function updateErpOaForm(id, data) {
  return request({
    url: '/api/demo/erp_oa_form',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaForm(id) {
  return request({
    url: `/api/demo/erp_oa_form/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
