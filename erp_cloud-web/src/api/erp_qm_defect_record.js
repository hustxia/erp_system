import request, { toPageData } from '@/utils/request'

// 不良记录接口：erp_qm_defect_record（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmDefectRecordList(params) {
  return request({
    url: '/api/demo/erp_qm_defect_record/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmDefectRecord(params) {
  return request({
    url: '/api/demo/erp_qm_defect_record/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmDefectRecordDetail(id) {
  return request({
    url: `/api/demo/erp_qm_defect_record/${id}`,
    method: 'get'
  })
}
export function createErpQmDefectRecord(data) {
  return request({
    url: '/api/demo/erp_qm_defect_record',
    method: 'post',
    data
  })
}
export function updateErpQmDefectRecord(id, data) {
  return request({
    url: '/api/demo/erp_qm_defect_record',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmDefectRecord(id) {
  return request({
    url: `/api/demo/erp_qm_defect_record/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
