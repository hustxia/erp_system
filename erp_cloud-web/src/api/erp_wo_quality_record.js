import request, { toPageData } from '@/utils/request'

// 工单质量记录接口：erp_wo_quality_record（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoQualityRecordList(params) {
  return request({
    url: '/api/demo/erp_wo_quality_record/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoQualityRecord(params) {
  return request({
    url: '/api/demo/erp_wo_quality_record/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoQualityRecordDetail(id) {
  return request({
    url: `/api/demo/erp_wo_quality_record/${id}`,
    method: 'get'
  })
}
export function createErpWoQualityRecord(data) {
  return request({
    url: '/api/demo/erp_wo_quality_record',
    method: 'post',
    data
  })
}
export function updateErpWoQualityRecord(id, data) {
  return request({
    url: '/api/demo/erp_wo_quality_record',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoQualityRecord(id) {
  return request({
    url: `/api/demo/erp_wo_quality_record/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
