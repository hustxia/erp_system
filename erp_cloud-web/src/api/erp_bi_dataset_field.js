import request, { toPageData } from '@/utils/request'

// 数据集字段接口：erp_bi_dataset_field（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiDatasetFieldList(params) {
  return request({
    url: '/api/demo/erp_bi_dataset_field/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiDatasetFieldOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_dataset_field/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiDatasetField(params) {
  return request({
    url: '/api/demo/erp_bi_dataset_field/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiDatasetFieldDetail(id) {
  return request({
    url: `/api/demo/erp_bi_dataset_field/${id}`,
    method: 'get'
  })
}
export function createErpBiDatasetField(data) {
  return request({
    url: '/api/demo/erp_bi_dataset_field',
    method: 'post',
    data
  })
}
export function updateErpBiDatasetField(id, data) {
  return request({
    url: '/api/demo/erp_bi_dataset_field',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiDatasetField(id) {
  return request({
    url: `/api/demo/erp_bi_dataset_field/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
