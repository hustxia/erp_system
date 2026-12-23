import request, { toPageData } from '@/utils/request'

// 设备处置接口：erp_em_disposal（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmDisposalList(params) {
  return request({
    url: '/api/demo/erp_em_disposal/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmDisposal(params) {
  return request({
    url: '/api/demo/erp_em_disposal/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmDisposalDetail(id) {
  return request({
    url: `/api/demo/erp_em_disposal/${id}`,
    method: 'get'
  })
}
export function createErpEmDisposal(data) {
  return request({
    url: '/api/demo/erp_em_disposal',
    method: 'post',
    data
  })
}
export function updateErpEmDisposal(id, data) {
  return request({
    url: '/api/demo/erp_em_disposal',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmDisposal(id) {
  return request({
    url: `/api/demo/erp_em_disposal/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
