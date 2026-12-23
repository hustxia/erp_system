import request, { toPageData } from '@/utils/request'

// 不良代码接口：erp_qm_defect（经网关 /api/demo）
// <gen:begin key="api-fns">
function toPageQuery(params) {
  const { page, size, ...query } = params || {}
  return { pageNum: page || 1, pageSize: size || 10, ...query }
}
export function getErpQmDefectList(params) {
  return request({
    url: '/api/demo/erp_qm_defect/page',
    method: 'post',
    data: toPageQuery(params)
  }).then(toPageData)
}
export function exportErpQmDefect(params) {
  return request({
    url: '/api/demo/erp_qm_defect/export',
    method: 'post',
    data: params || {},
    responseType: 'blob'
  })
}
export function getErpQmDefectDetail(id) {
  return request({
    url: `/api/demo/erp_qm_defect/${id}`,
    method: 'get'
  })
}
export function createErpQmDefect(data) {
  return request({
    url: '/api/demo/erp_qm_defect',
    method: 'post',
    data
  })
}
export function updateErpQmDefect(id, data) {
  return request({
    url: '/api/demo/erp_qm_defect',
    method: 'put',
    data: { ...data, id }
  })
}
export function deleteErpQmDefect(id) {
  return request({
    url: `/api/demo/erp_qm_defect/${id}`,
    method: 'delete'
  })
}
// <gen:end key="api-fns">
// ===== 以下为手写区：自定义请求写在这里，重新生成不会被覆盖 =====
