import request, { toPageData } from '@/utils/request'

// 独立需求接口：erp_mrp_demand（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpDemandList(params) {
  return request({
    url: '/api/demo/erp_mrp_demand/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpDemand(params) {
  return request({
    url: '/api/demo/erp_mrp_demand/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpDemandDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_demand/${id}`,
    method: 'get'
  })
}
export function createErpMrpDemand(data) {
  return request({
    url: '/api/demo/erp_mrp_demand',
    method: 'post',
    data
  })
}
export function updateErpMrpDemand(id, data) {
  return request({
    url: '/api/demo/erp_mrp_demand',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpDemand(id) {
  return request({
    url: `/api/demo/erp_mrp_demand/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
