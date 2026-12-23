import request, { toPageData } from '@/utils/request'

// 人事公告接口：erp_hr_announcement（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpHrAnnouncementList(params) {
  return request({
    url: '/api/demo/erp_hr_announcement/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpHrAnnouncement(params) {
  return request({
    url: '/api/demo/erp_hr_announcement/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpHrAnnouncementDetail(id) {
  return request({
    url: `/api/demo/erp_hr_announcement/${id}`,
    method: 'get'
  })
}
export function createErpHrAnnouncement(data) {
  return request({
    url: '/api/demo/erp_hr_announcement',
    method: 'post',
    data
  })
}
export function updateErpHrAnnouncement(id, data) {
  return request({
    url: '/api/demo/erp_hr_announcement',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpHrAnnouncement(id) {
  return request({
    url: `/api/demo/erp_hr_announcement/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
