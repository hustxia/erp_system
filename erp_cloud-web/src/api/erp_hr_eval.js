import request, { toPageData } from '@/utils/request'

// 员工评估接口：erp_hr_eval（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrEvalList(params) {
  return request({
    url: '/api/demo/erp_hr_eval/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrEval(params) {
  return request({
    url: '/api/demo/erp_hr_eval/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrEvalDetail(id) {
  return request({
    url: `/api/demo/erp_hr_eval/${id}`,
    method: 'get'
  })
}
export function createErpHrEval(data) {
  return request({
    url: '/api/demo/erp_hr_eval',
    method: 'post',
    data
  })
}
export function updateErpHrEval(id, data) {
  return request({
    url: '/api/demo/erp_hr_eval',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrEval(id) {
  return request({
    url: `/api/demo/erp_hr_eval/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
