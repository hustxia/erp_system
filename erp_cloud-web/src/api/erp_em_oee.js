import request, { toPageData } from '@/utils/request'

// OEE分析接口：erp_em_oee（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmOeeList(params) {
  return request({
    url: '/api/demo/erp_em_oee/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmOee(params) {
  return request({
    url: '/api/demo/erp_em_oee/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmOeeDetail(id) {
  return request({
    url: `/api/demo/erp_em_oee/${id}`,
    method: 'get'
  })
}
export function createErpEmOee(data) {
  return request({
    url: '/api/demo/erp_em_oee',
    method: 'post',
    data
  })
}
export function updateErpEmOee(id, data) {
  return request({
    url: '/api/demo/erp_em_oee',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmOee(id) {
  return request({
    url: `/api/demo/erp_em_oee/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
