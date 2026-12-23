import request, { toPageData } from '@/utils/request'

// 催款级别接口：erp_ar_dunning_level（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpArDunningLevelList(params) {
  return request({
    url: '/api/demo/erp_ar_dunning_level/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpArDunningLevel(params) {
  return request({
    url: '/api/demo/erp_ar_dunning_level/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpArDunningLevelDetail(id) {
  return request({
    url: `/api/demo/erp_ar_dunning_level/${id}`,
    method: 'get'
  })
}
export function createErpArDunningLevel(data) {
  return request({
    url: '/api/demo/erp_ar_dunning_level',
    method: 'post',
    data
  })
}
export function updateErpArDunningLevel(id, data) {
  return request({
    url: '/api/demo/erp_ar_dunning_level',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpArDunningLevel(id) {
  return request({
    url: `/api/demo/erp_ar_dunning_level/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
