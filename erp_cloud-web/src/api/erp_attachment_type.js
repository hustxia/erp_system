import request, { toPageData } from '@/utils/request'

// 附件类型接口：erp_attachment_type（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpAttachmentTypeList(params) {
  return request({
    url: '/api/demo/erp_attachment_type/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpAttachmentType(params) {
  return request({
    url: '/api/demo/erp_attachment_type/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpAttachmentTypeDetail(id) {
  return request({
    url: `/api/demo/erp_attachment_type/${id}`,
    method: 'get'
  })
}
export function createErpAttachmentType(data) {
  return request({
    url: '/api/demo/erp_attachment_type',
    method: 'post',
    data
  })
}
export function updateErpAttachmentType(id, data) {
  return request({
    url: '/api/demo/erp_attachment_type',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpAttachmentType(id) {
  return request({
    url: `/api/demo/erp_attachment_type/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
