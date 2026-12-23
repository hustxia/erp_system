import request, { toPageData } from '@/utils/request'

// 社保公积金接口：erp_hr_social（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrSocialList(params) {
  return request({
    url: '/api/demo/erp_hr_social/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrSocial(params) {
  return request({
    url: '/api/demo/erp_hr_social/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrSocialDetail(id) {
  return request({
    url: `/api/demo/erp_hr_social/${id}`,
    method: 'get'
  })
}
export function createErpHrSocial(data) {
  return request({
    url: '/api/demo/erp_hr_social',
    method: 'post',
    data
  })
}
export function updateErpHrSocial(id, data) {
  return request({
    url: '/api/demo/erp_hr_social',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrSocial(id) {
  return request({
    url: `/api/demo/erp_hr_social/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
