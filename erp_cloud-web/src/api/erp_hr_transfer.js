import request, { toPageData } from '@/utils/request'

// 异动调岗接口：erp_hr_transfer（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrTransferList(params) {
  return request({
    url: '/api/demo/erp_hr_transfer/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrTransfer(params) {
  return request({
    url: '/api/demo/erp_hr_transfer/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrTransferDetail(id) {
  return request({
    url: `/api/demo/erp_hr_transfer/${id}`,
    method: 'get'
  })
}
export function createErpHrTransfer(data) {
  return request({
    url: '/api/demo/erp_hr_transfer',
    method: 'post',
    data
  })
}
export function updateErpHrTransfer(id, data) {
  return request({
    url: '/api/demo/erp_hr_transfer',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrTransfer(id) {
  return request({
    url: `/api/demo/erp_hr_transfer/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
