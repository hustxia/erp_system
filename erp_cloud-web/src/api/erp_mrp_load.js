import request, { toPageData } from '@/utils/request'

// 负荷分析接口：erp_mrp_load（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpLoadList(params) {
  return request({
    url: '/api/demo/erp_mrp_load/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpLoad(params) {
  return request({
    url: '/api/demo/erp_mrp_load/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpLoadDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_load/${id}`,
    method: 'get'
  })
}
export function createErpMrpLoad(data) {
  return request({
    url: '/api/demo/erp_mrp_load',
    method: 'post',
    data
  })
}
export function updateErpMrpLoad(id, data) {
  return request({
    url: '/api/demo/erp_mrp_load',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpLoad(id) {
  return request({
    url: `/api/demo/erp_mrp_load/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
