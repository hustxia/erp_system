import request, { toPageData } from '@/utils/request'

// 附件接口：erp_oa_attachment（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpOaAttachmentList(params) {
  return request({
    url: '/api/demo/erp_oa_attachment/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpOaAttachment(params) {
  return request({
    url: '/api/demo/erp_oa_attachment/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpOaAttachmentDetail(id) {
  return request({
    url: `/api/demo/erp_oa_attachment/${id}`,
    method: 'get'
  })
}
export function createErpOaAttachment(data) {
  return request({
    url: '/api/demo/erp_oa_attachment',
    method: 'post',
    data
  })
}
export function updateErpOaAttachment(id, data) {
  return request({
    url: '/api/demo/erp_oa_attachment',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpOaAttachment(id) {
  return request({
    url: `/api/demo/erp_oa_attachment/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
