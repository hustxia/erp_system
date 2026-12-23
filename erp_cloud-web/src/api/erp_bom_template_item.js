import request, { toPageData } from '@/utils/request'

// 模板明细接口：erp_bom_template_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBomTemplateItemList(params) {
  return request({
    url: '/api/demo/erp_bom_template_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpBomTemplateItem(params) {
  return request({
    url: '/api/demo/erp_bom_template_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBomTemplateItemDetail(id) {
  return request({
    url: `/api/demo/erp_bom_template_item/${id}`,
    method: 'get'
  })
}
export function createErpBomTemplateItem(data) {
  return request({
    url: '/api/demo/erp_bom_template_item',
    method: 'post',
    data
  })
}
export function updateErpBomTemplateItem(id, data) {
  return request({
    url: '/api/demo/erp_bom_template_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBomTemplateItem(id) {
  return request({
    url: `/api/demo/erp_bom_template_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
