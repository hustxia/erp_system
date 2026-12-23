import request, { toPageData } from '@/utils/request'

// 数据集接口：erp_bi_dataset（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiDatasetList(params) {
  return request({
    url: '/api/demo/erp_bi_dataset/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiDatasetOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_dataset/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiDataset(params) {
  return request({
    url: '/api/demo/erp_bi_dataset/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiDatasetDetail(id) {
  return request({
    url: `/api/demo/erp_bi_dataset/${id}`,
    method: 'get'
  })
}
export function createErpBiDataset(data) {
  return request({
    url: '/api/demo/erp_bi_dataset',
    method: 'post',
    data
  })
}
export function updateErpBiDataset(id, data) {
  return request({
    url: '/api/demo/erp_bi_dataset',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiDataset(id) {
  return request({
    url: `/api/demo/erp_bi_dataset/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
