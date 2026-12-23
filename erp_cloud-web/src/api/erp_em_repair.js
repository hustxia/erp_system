import request, { toPageData } from '@/utils/request'

// 维修工单接口：erp_em_repair（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmRepairList(params) {
  return request({
    url: '/api/demo/erp_em_repair/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmRepair(params) {
  return request({
    url: '/api/demo/erp_em_repair/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmRepairDetail(id) {
  return request({
    url: `/api/demo/erp_em_repair/${id}`,
    method: 'get'
  })
}
export function createErpEmRepair(data) {
  return request({
    url: '/api/demo/erp_em_repair',
    method: 'post',
    data
  })
}
export function updateErpEmRepair(id, data) {
  return request({
    url: '/api/demo/erp_em_repair',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmRepair(id) {
  return request({
    url: `/api/demo/erp_em_repair/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
