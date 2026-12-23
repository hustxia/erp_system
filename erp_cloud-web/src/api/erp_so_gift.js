import request, { toPageData } from '@/utils/request'

// 赠品单接口：erp_so_gift（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpSoGiftList(params) {
  return request({
    url: '/api/demo/erp_so_gift/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpSoGift(params) {
  return request({
    url: '/api/demo/erp_so_gift/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpSoGiftDetail(id) {
  return request({
    url: `/api/demo/erp_so_gift/${id}`,
    method: 'get'
  })
}
export function createErpSoGift(data) {
  return request({
    url: '/api/demo/erp_so_gift',
    method: 'post',
    data
  })
}
export function updateErpSoGift(id, data) {
  return request({
    url: '/api/demo/erp_so_gift',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpSoGift(id) {
  return request({
    url: `/api/demo/erp_so_gift/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
