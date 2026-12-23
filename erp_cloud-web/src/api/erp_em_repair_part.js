import request, { toPageData } from '@/utils/request'

// 维修备件接口：erp_em_repair_part（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmRepairPartList(params) {
  return request({
    url: '/api/demo/erp_em_repair_part/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmRepairPart(params) {
  return request({
    url: '/api/demo/erp_em_repair_part/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmRepairPartDetail(id) {
  return request({
    url: `/api/demo/erp_em_repair_part/${id}`,
    method: 'get'
  })
}
export function createErpEmRepairPart(data) {
  return request({
    url: '/api/demo/erp_em_repair_part',
    method: 'post',
    data
  })
}
export function updateErpEmRepairPart(id, data) {
  return request({
    url: '/api/demo/erp_em_repair_part',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmRepairPart(id) {
  return request({
    url: `/api/demo/erp_em_repair_part/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
