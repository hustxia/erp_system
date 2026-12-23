import request, { toPageData } from '@/utils/request'

// 工单领料接口：erp_wo_pick（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoPickList(params) {
  return request({
    url: '/api/demo/erp_wo_pick/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoPick(params) {
  return request({
    url: '/api/demo/erp_wo_pick/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoPickDetail(id) {
  return request({
    url: `/api/demo/erp_wo_pick/${id}`,
    method: 'get'
  })
}
export function createErpWoPick(data) {
  return request({
    url: '/api/demo/erp_wo_pick',
    method: 'post',
    data
  })
}
export function updateErpWoPick(id, data) {
  return request({
    url: '/api/demo/erp_wo_pick',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoPick(id) {
  return request({
    url: `/api/demo/erp_wo_pick/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
