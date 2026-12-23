import request, { toPageData } from '@/utils/request'

// 能力需求计划接口：erp_mrp_crp（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpCrpList(params) {
  return request({
    url: '/api/demo/erp_mrp_crp/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpCrp(params) {
  return request({
    url: '/api/demo/erp_mrp_crp/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpCrpDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_crp/${id}`,
    method: 'get'
  })
}
export function createErpMrpCrp(data) {
  return request({
    url: '/api/demo/erp_mrp_crp',
    method: 'post',
    data
  })
}
export function updateErpMrpCrp(id, data) {
  return request({
    url: '/api/demo/erp_mrp_crp',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpCrp(id) {
  return request({
    url: `/api/demo/erp_mrp_crp/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
