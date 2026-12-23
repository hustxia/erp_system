import request, { toPageData } from '@/utils/request'

// 不良统计接口：erp_qm_defect_stat（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmDefectStatList(params) {
  return request({
    url: '/api/demo/erp_qm_defect_stat/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmDefectStat(params) {
  return request({
    url: '/api/demo/erp_qm_defect_stat/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmDefectStatDetail(id) {
  return request({
    url: `/api/demo/erp_qm_defect_stat/${id}`,
    method: 'get'
  })
}
export function createErpQmDefectStat(data) {
  return request({
    url: '/api/demo/erp_qm_defect_stat',
    method: 'post',
    data
  })
}
export function updateErpQmDefectStat(id, data) {
  return request({
    url: '/api/demo/erp_qm_defect_stat',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmDefectStat(id) {
  return request({
    url: `/api/demo/erp_qm_defect_stat/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
