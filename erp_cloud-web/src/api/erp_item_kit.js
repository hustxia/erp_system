import request, { toPageData } from '@/utils/request'

// 物料打包清单接口：erp_item_kit（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpItemKitList(params) {
  return request({
    url: '/api/demo/erp_item_kit/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpItemKit(params) {
  return request({
    url: '/api/demo/erp_item_kit/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpItemKitDetail(id) {
  return request({
    url: `/api/demo/erp_item_kit/${id}`,
    method: 'get'
  })
}
export function createErpItemKit(data) {
  return request({
    url: '/api/demo/erp_item_kit',
    method: 'post',
    data
  })
}
export function updateErpItemKit(id, data) {
  return request({
    url: '/api/demo/erp_item_kit',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpItemKit(id) {
  return request({
    url: `/api/demo/erp_item_kit/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
