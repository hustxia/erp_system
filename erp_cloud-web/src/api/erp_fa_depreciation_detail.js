import request, { toPageData } from '@/utils/request'

// 折旧明细接口：erp_fa_depreciation_detail（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaDepreciationDetailList(params) {
  return request({
    url: '/api/demo/erp_fa_depreciation_detail/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaDepreciationDetail(params) {
  return request({
    url: '/api/demo/erp_fa_depreciation_detail/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaDepreciationDetailDetail(id) {
  return request({
    url: `/api/demo/erp_fa_depreciation_detail/${id}`,
    method: 'get'
  })
}
export function createErpFaDepreciationDetail(data) {
  return request({
    url: '/api/demo/erp_fa_depreciation_detail',
    method: 'post',
    data
  })
}
export function updateErpFaDepreciationDetail(id, data) {
  return request({
    url: '/api/demo/erp_fa_depreciation_detail',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaDepreciationDetail(id) {
  return request({
    url: `/api/demo/erp_fa_depreciation_detail/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
