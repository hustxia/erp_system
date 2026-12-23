import request, { toPageData } from '@/utils/request'

// 标签打印接口：erp_wo_label（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoLabelList(params) {
  return request({
    url: '/api/demo/erp_wo_label/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoLabel(params) {
  return request({
    url: '/api/demo/erp_wo_label/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoLabelDetail(id) {
  return request({
    url: `/api/demo/erp_wo_label/${id}`,
    method: 'get'
  })
}
export function createErpWoLabel(data) {
  return request({
    url: '/api/demo/erp_wo_label',
    method: 'post',
    data
  })
}
export function updateErpWoLabel(id, data) {
  return request({
    url: '/api/demo/erp_wo_label',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoLabel(id) {
  return request({
    url: `/api/demo/erp_wo_label/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
