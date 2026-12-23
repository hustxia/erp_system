import request, { toPageData } from '@/utils/request'

// 数据源接口：erp_bi_datasource（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpBiDatasourceList(params) {
  return request({
    url: '/api/demo/erp_bi_datasource/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function getErpBiDatasourceOptions(refTable, label, keyword) {
  return request({
    url: '/api/demo/erp_bi_datasource/options',
    method: 'get',
    params: { refTable, label, keyword }
  })
}
export function exportErpBiDatasource(params) {
  return request({
    url: '/api/demo/erp_bi_datasource/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpBiDatasourceDetail(id) {
  return request({
    url: `/api/demo/erp_bi_datasource/${id}`,
    method: 'get'
  })
}
export function createErpBiDatasource(data) {
  return request({
    url: '/api/demo/erp_bi_datasource',
    method: 'post',
    data
  })
}
export function updateErpBiDatasource(id, data) {
  return request({
    url: '/api/demo/erp_bi_datasource',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpBiDatasource(id) {
  return request({
    url: `/api/demo/erp_bi_datasource/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
