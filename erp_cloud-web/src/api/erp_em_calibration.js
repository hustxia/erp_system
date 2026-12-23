import request, { toPageData } from '@/utils/request'

// 设备校验接口：erp_em_calibration（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmCalibrationList(params) {
  return request({
    url: '/api/demo/erp_em_calibration/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmCalibration(params) {
  return request({
    url: '/api/demo/erp_em_calibration/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmCalibrationDetail(id) {
  return request({
    url: `/api/demo/erp_em_calibration/${id}`,
    method: 'get'
  })
}
export function createErpEmCalibration(data) {
  return request({
    url: '/api/demo/erp_em_calibration',
    method: 'post',
    data
  })
}
export function updateErpEmCalibration(id, data) {
  return request({
    url: '/api/demo/erp_em_calibration',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmCalibration(id) {
  return request({
    url: `/api/demo/erp_em_calibration/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
