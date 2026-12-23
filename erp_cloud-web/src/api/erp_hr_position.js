import request, { toPageData } from '@/utils/request'

// 职位档案接口：erp_hr_position（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrPositionList(params) {
  return request({
    url: '/api/demo/erp_hr_position/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrPosition(params) {
  return request({
    url: '/api/demo/erp_hr_position/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrPositionDetail(id) {
  return request({
    url: `/api/demo/erp_hr_position/${id}`,
    method: 'get'
  })
}
export function createErpHrPosition(data) {
  return request({
    url: '/api/demo/erp_hr_position',
    method: 'post',
    data
  })
}
export function updateErpHrPosition(id, data) {
  return request({
    url: '/api/demo/erp_hr_position',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrPosition(id) {
  return request({
    url: `/api/demo/erp_hr_position/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
