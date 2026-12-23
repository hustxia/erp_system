import request, { toPageData } from '@/utils/request'

// 招聘需求接口：erp_hr_recruit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrRecruitList(params) {
  return request({
    url: '/api/demo/erp_hr_recruit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrRecruit(params) {
  return request({
    url: '/api/demo/erp_hr_recruit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrRecruitDetail(id) {
  return request({
    url: `/api/demo/erp_hr_recruit/${id}`,
    method: 'get'
  })
}
export function createErpHrRecruit(data) {
  return request({
    url: '/api/demo/erp_hr_recruit',
    method: 'post',
    data
  })
}
export function updateErpHrRecruit(id, data) {
  return request({
    url: '/api/demo/erp_hr_recruit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrRecruit(id) {
  return request({
    url: `/api/demo/erp_hr_recruit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
