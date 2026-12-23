import request, { toPageData } from '@/utils/request'

// 数据快照接口：erp_bi_snapshot（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiSnapshotList(params) {
  return request({
    url: '/api/demo/erp_bi_snapshot/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiSnapshotOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_snapshot/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiSnapshot(params) {
  return request({
    url: '/api/demo/erp_bi_snapshot/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiSnapshotDetail(id) {
  return request({
    url: `/api/demo/erp_bi_snapshot/${id}`,
    method: 'get'
  })
}
export function createErpBiSnapshot(data) {
  return request({
    url: '/api/demo/erp_bi_snapshot',
    method: 'post',
    data
  })
}
export function updateErpBiSnapshot(id, data) {
  return request({
    url: '/api/demo/erp_bi_snapshot',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiSnapshot(id) {
  return request({
    url: `/api/demo/erp_bi_snapshot/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
