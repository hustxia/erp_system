import request, { toPageData } from '@/utils/request'

// 资产类别接口：erp_fa_category（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaCategoryList(params) {
  return request({
    url: '/api/demo/erp_fa_category/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaCategory(params) {
  return request({
    url: '/api/demo/erp_fa_category/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaCategoryDetail(id) {
  return request({
    url: `/api/demo/erp_fa_category/${id}`,
    method: 'get'
  })
}
export function createErpFaCategory(data) {
  return request({
    url: '/api/demo/erp_fa_category',
    method: 'post',
    data
  })
}
export function updateErpFaCategory(id, data) {
  return request({
    url: '/api/demo/erp_fa_category',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaCategory(id) {
  return request({
    url: `/api/demo/erp_fa_category/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
