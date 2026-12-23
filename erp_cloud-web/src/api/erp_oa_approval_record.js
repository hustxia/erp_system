import request, { toPageData } from '@/utils/request'

// 审批记录接口：erp_oa_approval_record（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaApprovalRecordList(params) {
  return request({
    url: '/api/demo/erp_oa_approval_record/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaApprovalRecord(params) {
  return request({
    url: '/api/demo/erp_oa_approval_record/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaApprovalRecordDetail(id) {
  return request({
    url: `/api/demo/erp_oa_approval_record/${id}`,
    method: 'get'
  })
}
export function createErpOaApprovalRecord(data) {
  return request({
    url: '/api/demo/erp_oa_approval_record',
    method: 'post',
    data
  })
}
export function updateErpOaApprovalRecord(id, data) {
  return request({
    url: '/api/demo/erp_oa_approval_record',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaApprovalRecord(id) {
  return request({
    url: `/api/demo/erp_oa_approval_record/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
