import request, { toPageData } from '@/utils/request'

// 设备档案接口：erp_em_equipment（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpEmEquipmentList(params) {
  return request({
    url: '/api/demo/erp_em_equipment/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpEmEquipment(params) {
  return request({
    url: '/api/demo/erp_em_equipment/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpEmEquipmentDetail(id) {
  return request({
    url: `/api/demo/erp_em_equipment/${id}`,
    method: 'get'
  })
}
export function createErpEmEquipment(data) {
  return request({
    url: '/api/demo/erp_em_equipment',
    method: 'post',
    data
  })
}
export function updateErpEmEquipment(id, data) {
  return request({
    url: '/api/demo/erp_em_equipment',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpEmEquipment(id) {
  return request({
    url: `/api/demo/erp_em_equipment/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
