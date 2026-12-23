import request, { toPageData } from '@/utils/request'

// 返工单接口：erp_wo_rework（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoReworkList(params) {
  return request({
    url: '/api/demo/erp_wo_rework/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoRework(params) {
  return request({
    url: '/api/demo/erp_wo_rework/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoReworkDetail(id) {
  return request({
    url: `/api/demo/erp_wo_rework/${id}`,
    method: 'get'
  })
}
export function createErpWoRework(data) {
  return request({
    url: '/api/demo/erp_wo_rework',
    method: 'post',
    data
  })
}
export function updateErpWoRework(id, data) {
  return request({
    url: '/api/demo/erp_wo_rework',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoRework(id) {
  return request({
    url: `/api/demo/erp_wo_rework/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
