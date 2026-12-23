import request, { toPageData } from '@/utils/request'

// 量具校准接口：erp_qm_calibration（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmCalibrationList(params) {
  return request({
    url: '/api/demo/erp_qm_calibration/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmCalibration(params) {
  return request({
    url: '/api/demo/erp_qm_calibration/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmCalibrationDetail(id) {
  return request({
    url: `/api/demo/erp_qm_calibration/${id}`,
    method: 'get'
  })
}
export function createErpQmCalibration(data) {
  return request({
    url: '/api/demo/erp_qm_calibration',
    method: 'post',
    data
  })
}
export function updateErpQmCalibration(id, data) {
  return request({
    url: '/api/demo/erp_qm_calibration',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmCalibration(id) {
  return request({
    url: `/api/demo/erp_qm_calibration/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
