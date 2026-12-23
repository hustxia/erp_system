import request, { toPageData } from '@/utils/request'

// 折旧调整接口：erp_fa_depreciation_adjust（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaDepreciationAdjustList(params) {
  return request({
    url: '/api/demo/erp_fa_depreciation_adjust/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaDepreciationAdjust(params) {
  return request({
    url: '/api/demo/erp_fa_depreciation_adjust/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaDepreciationAdjustDetail(id) {
  return request({
    url: `/api/demo/erp_fa_depreciation_adjust/${id}`,
    method: 'get'
  })
}
export function createErpFaDepreciationAdjust(data) {
  return request({
    url: '/api/demo/erp_fa_depreciation_adjust',
    method: 'post',
    data
  })
}
export function updateErpFaDepreciationAdjust(id, data) {
  return request({
    url: '/api/demo/erp_fa_depreciation_adjust',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaDepreciationAdjust(id) {
  return request({
    url: `/api/demo/erp_fa_depreciation_adjust/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
