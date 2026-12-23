import request, { toPageData } from '@/utils/request'

// 字典明细接口：erp_dictionary_item（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpDictionaryItemList(params) {
  return request({
    url: '/api/demo/erp_dictionary_item/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpDictionaryItem(params) {
  return request({
    url: '/api/demo/erp_dictionary_item/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpDictionaryItemDetail(id) {
  return request({
    url: `/api/demo/erp_dictionary_item/${id}`,
    method: 'get'
  })
}
export function createErpDictionaryItem(data) {
  return request({
    url: '/api/demo/erp_dictionary_item',
    method: 'post',
    data
  })
}
export function updateErpDictionaryItem(id, data) {
  return request({
    url: '/api/demo/erp_dictionary_item',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpDictionaryItem(id) {
  return request({
    url: `/api/demo/erp_dictionary_item/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
