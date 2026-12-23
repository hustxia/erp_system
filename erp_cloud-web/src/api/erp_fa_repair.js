import request, { toPageData } from '@/utils/request'

// 维修记录接口：erp_fa_repair（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaRepairList(params) {
  return request({
    url: '/api/demo/erp_fa_repair/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaRepair(params) {
  return request({
    url: '/api/demo/erp_fa_repair/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaRepairDetail(id) {
  return request({
    url: `/api/demo/erp_fa_repair/${id}`,
    method: 'get'
  })
}
export function createErpFaRepair(data) {
  return request({
    url: '/api/demo/erp_fa_repair',
    method: 'post',
    data
  })
}
export function updateErpFaRepair(id, data) {
  return request({
    url: '/api/demo/erp_fa_repair',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaRepair(id) {
  return request({
    url: `/api/demo/erp_fa_repair/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
