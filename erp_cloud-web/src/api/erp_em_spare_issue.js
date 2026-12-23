import request, { toPageData } from '@/utils/request'

// 备件领用接口：erp_em_spare_issue（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmSpareIssueList(params) {
  return request({
    url: '/api/demo/erp_em_spare_issue/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmSpareIssue(params) {
  return request({
    url: '/api/demo/erp_em_spare_issue/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmSpareIssueDetail(id) {
  return request({
    url: `/api/demo/erp_em_spare_issue/${id}`,
    method: 'get'
  })
}
export function createErpEmSpareIssue(data) {
  return request({
    url: '/api/demo/erp_em_spare_issue',
    method: 'post',
    data
  })
}
export function updateErpEmSpareIssue(id, data) {
  return request({
    url: '/api/demo/erp_em_spare_issue',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmSpareIssue(id) {
  return request({
    url: `/api/demo/erp_em_spare_issue/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
