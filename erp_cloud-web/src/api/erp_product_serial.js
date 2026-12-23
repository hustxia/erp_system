import request, { toPageData } from '@/utils/request'

// 产品序列号接口：erp_product_serial（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProductSerialList(params) {
  return request({
    url: '/api/demo/erp_product_serial/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProductSerial(params) {
  return request({
    url: '/api/demo/erp_product_serial/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProductSerialDetail(id) {
  return request({
    url: `/api/demo/erp_product_serial/${id}`,
    method: 'get'
  })
}
export function createErpProductSerial(data) {
  return request({
    url: '/api/demo/erp_product_serial',
    method: 'post',
    data
  })
}
export function updateErpProductSerial(id, data) {
  return request({
    url: '/api/demo/erp_product_serial',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProductSerial(id) {
  return request({
    url: `/api/demo/erp_product_serial/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
