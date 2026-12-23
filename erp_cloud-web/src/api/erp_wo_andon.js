import request, { toPageData } from '@/utils/request'

// 安灯呼叫接口：erp_wo_andon（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpWoAndonList(params) {
  return request({
    url: '/api/demo/erp_wo_andon/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpWoAndon(params) {
  return request({
    url: '/api/demo/erp_wo_andon/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpWoAndonDetail(id) {
  return request({
    url: `/api/demo/erp_wo_andon/${id}`,
    method: 'get'
  })
}
export function createErpWoAndon(data) {
  return request({
    url: '/api/demo/erp_wo_andon',
    method: 'post',
    data
  })
}
export function updateErpWoAndon(id, data) {
  return request({
    url: '/api/demo/erp_wo_andon',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpWoAndon(id) {
  return request({
    url: `/api/demo/erp_wo_andon/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
