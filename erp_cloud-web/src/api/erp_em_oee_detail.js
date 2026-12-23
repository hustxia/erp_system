import request, { toPageData } from '@/utils/request'

// OEE明细接口：erp_em_oee_detail（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmOeeDetailList(params) {
  return request({
    url: '/api/demo/erp_em_oee_detail/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmOeeDetail(params) {
  return request({
    url: '/api/demo/erp_em_oee_detail/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmOeeDetailDetail(id) {
  return request({
    url: `/api/demo/erp_em_oee_detail/${id}`,
    method: 'get'
  })
}
export function createErpEmOeeDetail(data) {
  return request({
    url: '/api/demo/erp_em_oee_detail',
    method: 'post',
    data
  })
}
export function updateErpEmOeeDetail(id, data) {
  return request({
    url: '/api/demo/erp_em_oee_detail',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmOeeDetail(id) {
  return request({
    url: `/api/demo/erp_em_oee_detail/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
