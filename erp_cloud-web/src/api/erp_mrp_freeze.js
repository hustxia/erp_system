import request, { toPageData } from '@/utils/request'

// 计划冻结接口：erp_mrp_freeze（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpFreezeList(params) {
  return request({
    url: '/api/demo/erp_mrp_freeze/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpFreeze(params) {
  return request({
    url: '/api/demo/erp_mrp_freeze/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpFreezeDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_freeze/${id}`,
    method: 'get'
  })
}
export function createErpMrpFreeze(data) {
  return request({
    url: '/api/demo/erp_mrp_freeze',
    method: 'post',
    data
  })
}
export function updateErpMrpFreeze(id, data) {
  return request({
    url: '/api/demo/erp_mrp_freeze',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpFreeze(id) {
  return request({
    url: `/api/demo/erp_mrp_freeze/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
