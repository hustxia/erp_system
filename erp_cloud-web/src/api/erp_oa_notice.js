import request, { toPageData } from '@/utils/request'

// 通知公告接口：erp_oa_notice（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaNoticeList(params) {
  return request({
    url: '/api/demo/erp_oa_notice/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaNotice(params) {
  return request({
    url: '/api/demo/erp_oa_notice/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaNoticeDetail(id) {
  return request({
    url: `/api/demo/erp_oa_notice/${id}`,
    method: 'get'
  })
}
export function createErpOaNotice(data) {
  return request({
    url: '/api/demo/erp_oa_notice',
    method: 'post',
    data
  })
}
export function updateErpOaNotice(id, data) {
  return request({
    url: '/api/demo/erp_oa_notice',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaNotice(id) {
  return request({
    url: `/api/demo/erp_oa_notice/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
