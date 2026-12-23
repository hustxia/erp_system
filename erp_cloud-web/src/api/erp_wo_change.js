import request, { toPageData } from '@/utils/request'

// 工单变更接口：erp_wo_change（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoChangeList(params) {
  return request({
    url: '/api/demo/erp_wo_change/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoChange(params) {
  return request({
    url: '/api/demo/erp_wo_change/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoChangeDetail(id) {
  return request({
    url: `/api/demo/erp_wo_change/${id}`,
    method: 'get'
  })
}
export function createErpWoChange(data) {
  return request({
    url: '/api/demo/erp_wo_change',
    method: 'post',
    data
  })
}
export function updateErpWoChange(id, data) {
  return request({
    url: '/api/demo/erp_wo_change',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoChange(id) {
  return request({
    url: `/api/demo/erp_wo_change/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
