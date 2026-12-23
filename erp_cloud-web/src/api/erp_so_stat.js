import request, { toPageData } from '@/utils/request'

// 销售统计接口：erp_so_stat（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoStatList(params) {
  return request({
    url: '/api/demo/erp_so_stat/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoStat(params) {
  return request({
    url: '/api/demo/erp_so_stat/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoStatDetail(id) {
  return request({
    url: `/api/demo/erp_so_stat/${id}`,
    method: 'get'
  })
}
export function createErpSoStat(data) {
  return request({
    url: '/api/demo/erp_so_stat',
    method: 'post',
    data
  })
}
export function updateErpSoStat(id, data) {
  return request({
    url: '/api/demo/erp_so_stat',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoStat(id) {
  return request({
    url: `/api/demo/erp_so_stat/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
