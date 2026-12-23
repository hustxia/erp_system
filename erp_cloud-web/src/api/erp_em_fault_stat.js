import request, { toPageData } from '@/utils/request'

// 故障统计接口：erp_em_fault_stat（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmFaultStatList(params) {
  return request({
    url: '/api/demo/erp_em_fault_stat/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmFaultStat(params) {
  return request({
    url: '/api/demo/erp_em_fault_stat/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmFaultStatDetail(id) {
  return request({
    url: `/api/demo/erp_em_fault_stat/${id}`,
    method: 'get'
  })
}
export function createErpEmFaultStat(data) {
  return request({
    url: '/api/demo/erp_em_fault_stat',
    method: 'post',
    data
  })
}
export function updateErpEmFaultStat(id, data) {
  return request({
    url: '/api/demo/erp_em_fault_stat',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmFaultStat(id) {
  return request({
    url: `/api/demo/erp_em_fault_stat/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
