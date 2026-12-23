import request, { toPageData } from '@/utils/request'

// 法人实体接口：erp_legal_entity（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpLegalEntityList(params) {
  return request({
    url: '/api/demo/erp_legal_entity/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpLegalEntity(params) {
  return request({
    url: '/api/demo/erp_legal_entity/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpLegalEntityDetail(id) {
  return request({
    url: `/api/demo/erp_legal_entity/${id}`,
    method: 'get'
  })
}
export function createErpLegalEntity(data) {
  return request({
    url: '/api/demo/erp_legal_entity',
    method: 'post',
    data
  })
}
export function updateErpLegalEntity(id, data) {
  return request({
    url: '/api/demo/erp_legal_entity',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpLegalEntity(id) {
  return request({
    url: `/api/demo/erp_legal_entity/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
