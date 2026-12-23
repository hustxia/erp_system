import request, { toPageData } from '@/utils/request'

// 折旧计提接口：erp_fa_depreciation（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpFaDepreciationList(params) {
  return request({
    url: '/api/demo/erp_fa_depreciation/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpFaDepreciation(params) {
  return request({
    url: '/api/demo/erp_fa_depreciation/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpFaDepreciationDetail(id) {
  return request({
    url: `/api/demo/erp_fa_depreciation/${id}`,
    method: 'get'
  })
}
export function createErpFaDepreciation(data) {
  return request({
    url: '/api/demo/erp_fa_depreciation',
    method: 'post',
    data
  })
}
export function updateErpFaDepreciation(id, data) {
  return request({
    url: '/api/demo/erp_fa_depreciation',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpFaDepreciation(id) {
  return request({
    url: `/api/demo/erp_fa_depreciation/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
