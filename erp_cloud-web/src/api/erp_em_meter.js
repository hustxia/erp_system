import request, { toPageData } from '@/utils/request'

// 设备仪表接口：erp_em_meter（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmMeterList(params) {
  return request({
    url: '/api/demo/erp_em_meter/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmMeter(params) {
  return request({
    url: '/api/demo/erp_em_meter/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmMeterDetail(id) {
  return request({
    url: `/api/demo/erp_em_meter/${id}`,
    method: 'get'
  })
}
export function createErpEmMeter(data) {
  return request({
    url: '/api/demo/erp_em_meter',
    method: 'post',
    data
  })
}
export function updateErpEmMeter(id, data) {
  return request({
    url: '/api/demo/erp_em_meter',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmMeter(id) {
  return request({
    url: `/api/demo/erp_em_meter/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
