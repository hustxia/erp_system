import request, { toPageData } from '@/utils/request'

// 工艺卡接口：erp_process_card（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpProcessCardList(params) {
  return request({
    url: '/api/demo/erp_process_card/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpProcessCard(params) {
  return request({
    url: '/api/demo/erp_process_card/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpProcessCardDetail(id) {
  return request({
    url: `/api/demo/erp_process_card/${id}`,
    method: 'get'
  })
}
export function createErpProcessCard(data) {
  return request({
    url: '/api/demo/erp_process_card',
    method: 'post',
    data
  })
}
export function updateErpProcessCard(id, data) {
  return request({
    url: '/api/demo/erp_process_card',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpProcessCard(id) {
  return request({
    url: `/api/demo/erp_process_card/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
