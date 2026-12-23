import request, { toPageData } from '@/utils/request'

// 采购统计接口：erp_po_stat（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpPoStatList(params) {
  return request({
    url: '/api/demo/erp_po_stat/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpPoStat(params) {
  return request({
    url: '/api/demo/erp_po_stat/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpPoStatDetail(id) {
  return request({
    url: `/api/demo/erp_po_stat/${id}`,
    method: 'get'
  })
}
export function createErpPoStat(data) {
  return request({
    url: '/api/demo/erp_po_stat',
    method: 'post',
    data
  })
}
export function updateErpPoStat(id, data) {
  return request({
    url: '/api/demo/erp_po_stat',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpPoStat(id) {
  return request({
    url: `/api/demo/erp_po_stat/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
