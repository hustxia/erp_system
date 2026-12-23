import request, { toPageData } from '@/utils/request'

// 工单打印接口：erp_wo_print（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoPrintList(params) {
  return request({
    url: '/api/demo/erp_wo_print/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoPrint(params) {
  return request({
    url: '/api/demo/erp_wo_print/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoPrintDetail(id) {
  return request({
    url: `/api/demo/erp_wo_print/${id}`,
    method: 'get'
  })
}
export function createErpWoPrint(data) {
  return request({
    url: '/api/demo/erp_wo_print',
    method: 'post',
    data
  })
}
export function updateErpWoPrint(id, data) {
  return request({
    url: '/api/demo/erp_wo_print',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoPrint(id) {
  return request({
    url: `/api/demo/erp_wo_print/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
