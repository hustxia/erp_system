import request, { toPageData } from '@/utils/request'

// 设备型号接口：erp_em_model（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmModelList(params) {
  return request({
    url: '/api/demo/erp_em_model/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmModel(params) {
  return request({
    url: '/api/demo/erp_em_model/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmModelDetail(id) {
  return request({
    url: `/api/demo/erp_em_model/${id}`,
    method: 'get'
  })
}
export function createErpEmModel(data) {
  return request({
    url: '/api/demo/erp_em_model',
    method: 'post',
    data
  })
}
export function updateErpEmModel(id, data) {
  return request({
    url: '/api/demo/erp_em_model',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmModel(id) {
  return request({
    url: `/api/demo/erp_em_model/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
