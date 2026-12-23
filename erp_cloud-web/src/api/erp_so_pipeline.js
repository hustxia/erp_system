import request, { toPageData } from '@/utils/request'

// 销售机会接口：erp_so_pipeline（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoPipelineList(params) {
  return request({
    url: '/api/demo/erp_so_pipeline/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoPipeline(params) {
  return request({
    url: '/api/demo/erp_so_pipeline/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoPipelineDetail(id) {
  return request({
    url: `/api/demo/erp_so_pipeline/${id}`,
    method: 'get'
  })
}
export function createErpSoPipeline(data) {
  return request({
    url: '/api/demo/erp_so_pipeline',
    method: 'post',
    data
  })
}
export function updateErpSoPipeline(id, data) {
  return request({
    url: '/api/demo/erp_so_pipeline',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoPipeline(id) {
  return request({
    url: `/api/demo/erp_so_pipeline/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
