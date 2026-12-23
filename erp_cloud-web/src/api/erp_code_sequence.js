import request, { toPageData } from '@/utils/request'

// 单据流水号接口：erp_code_sequence（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpCodeSequenceList(params) {
  return request({
    url: '/api/demo/erp_code_sequence/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpCodeSequence(params) {
  return request({
    url: '/api/demo/erp_code_sequence/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpCodeSequenceDetail(id) {
  return request({
    url: `/api/demo/erp_code_sequence/${id}`,
    method: 'get'
  })
}
export function createErpCodeSequence(data) {
  return request({
    url: '/api/demo/erp_code_sequence',
    method: 'post',
    data
  })
}
export function updateErpCodeSequence(id, data) {
  return request({
    url: '/api/demo/erp_code_sequence',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpCodeSequence(id) {
  return request({
    url: `/api/demo/erp_code_sequence/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
