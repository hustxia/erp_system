import request, { toPageData } from '@/utils/request'

// 库存解冻接口：erp_inv_unfreeze（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpInvUnfreezeList(params) {
  return request({
    url: '/api/demo/erp_inv_unfreeze/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpInvUnfreeze(params) {
  return request({
    url: '/api/demo/erp_inv_unfreeze/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpInvUnfreezeDetail(id) {
  return request({
    url: `/api/demo/erp_inv_unfreeze/${id}`,
    method: 'get'
  })
}
export function createErpInvUnfreeze(data) {
  return request({
    url: '/api/demo/erp_inv_unfreeze',
    method: 'post',
    data
  })
}
export function updateErpInvUnfreeze(id, data) {
  return request({
    url: '/api/demo/erp_inv_unfreeze',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpInvUnfreeze(id) {
  return request({
    url: `/api/demo/erp_inv_unfreeze/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
