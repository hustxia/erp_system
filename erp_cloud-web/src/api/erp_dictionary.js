import request, { toPageData } from '@/utils/request'

// 数据字典接口：erp_dictionary（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpDictionaryList(params) {
  return request({
    url: '/api/demo/erp_dictionary/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpDictionary(params) {
  return request({
    url: '/api/demo/erp_dictionary/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpDictionaryDetail(id) {
  return request({
    url: `/api/demo/erp_dictionary/${id}`,
    method: 'get'
  })
}
export function createErpDictionary(data) {
  return request({
    url: '/api/demo/erp_dictionary',
    method: 'post',
    data
  })
}
export function updateErpDictionary(id, data) {
  return request({
    url: '/api/demo/erp_dictionary',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpDictionary(id) {
  return request({
    url: `/api/demo/erp_dictionary/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
