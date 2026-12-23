import request, { toPageData } from '@/utils/request'

// 培训计划接口：erp_hr_training（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrTrainingList(params) {
  return request({
    url: '/api/demo/erp_hr_training/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrTraining(params) {
  return request({
    url: '/api/demo/erp_hr_training/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrTrainingDetail(id) {
  return request({
    url: `/api/demo/erp_hr_training/${id}`,
    method: 'get'
  })
}
export function createErpHrTraining(data) {
  return request({
    url: '/api/demo/erp_hr_training',
    method: 'post',
    data
  })
}
export function updateErpHrTraining(id, data) {
  return request({
    url: '/api/demo/erp_hr_training',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrTraining(id) {
  return request({
    url: `/api/demo/erp_hr_training/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
