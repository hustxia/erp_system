import request, { toPageData } from '@/utils/request'

// 工作中心接口：erp_workcenter（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWorkcenterList(params) {
  return request({
    url: '/api/demo/erp_workcenter/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWorkcenter(params) {
  return request({
    url: '/api/demo/erp_workcenter/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWorkcenterDetail(id) {
  return request({
    url: `/api/demo/erp_workcenter/${id}`,
    method: 'get'
  })
}
export function createErpWorkcenter(data) {
  return request({
    url: '/api/demo/erp_workcenter',
    method: 'post',
    data
  })
}
export function updateErpWorkcenter(id, data) {
  return request({
    url: '/api/demo/erp_workcenter',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWorkcenter(id) {
  return request({
    url: `/api/demo/erp_workcenter/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
