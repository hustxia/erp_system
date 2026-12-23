import request, { toPageData } from '@/utils/request'

// 订单转换接口：erp_mrp_convert（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpMrpConvertList(params) {
  return request({
    url: '/api/demo/erp_mrp_convert/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpMrpConvert(params) {
  return request({
    url: '/api/demo/erp_mrp_convert/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpMrpConvertDetail(id) {
  return request({
    url: `/api/demo/erp_mrp_convert/${id}`,
    method: 'get'
  })
}
export function createErpMrpConvert(data) {
  return request({
    url: '/api/demo/erp_mrp_convert',
    method: 'post',
    data
  })
}
export function updateErpMrpConvert(id, data) {
  return request({
    url: '/api/demo/erp_mrp_convert',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpMrpConvert(id) {
  return request({
    url: `/api/demo/erp_mrp_convert/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
