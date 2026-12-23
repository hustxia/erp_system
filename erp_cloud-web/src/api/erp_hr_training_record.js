import request, { toPageData } from '@/utils/request'

// 培训记录接口：erp_hr_training_record（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrTrainingRecordList(params) {
  return request({
    url: '/api/demo/erp_hr_training_record/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrTrainingRecord(params) {
  return request({
    url: '/api/demo/erp_hr_training_record/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrTrainingRecordDetail(id) {
  return request({
    url: `/api/demo/erp_hr_training_record/${id}`,
    method: 'get'
  })
}
export function createErpHrTrainingRecord(data) {
  return request({
    url: '/api/demo/erp_hr_training_record',
    method: 'post',
    data
  })
}
export function updateErpHrTrainingRecord(id, data) {
  return request({
    url: '/api/demo/erp_hr_training_record',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrTrainingRecord(id) {
  return request({
    url: `/api/demo/erp_hr_training_record/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
