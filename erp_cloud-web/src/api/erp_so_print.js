import request, { toPageData } from '@/utils/request'

// 销售打印接口：erp_so_print（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoPrintList(params) {
  return request({
    url: '/api/demo/erp_so_print/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoPrint(params) {
  return request({
    url: '/api/demo/erp_so_print/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoPrintDetail(id) {
  return request({
    url: `/api/demo/erp_so_print/${id}`,
    method: 'get'
  })
}
export function createErpSoPrint(data) {
  return request({
    url: '/api/demo/erp_so_print',
    method: 'post',
    data
  })
}
export function updateErpSoPrint(id, data) {
  return request({
    url: '/api/demo/erp_so_print',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoPrint(id) {
  return request({
    url: `/api/demo/erp_so_print/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
